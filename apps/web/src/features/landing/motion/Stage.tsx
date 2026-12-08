"use client";

import gsap from "gsap";
import { ScrollTrigger } from "gsap/ScrollTrigger";
import { useEffect } from "react";
import * as THREE from "three";
import { RoomEnvironment } from "three/addons/environments/RoomEnvironment.js";
import { RoundedBoxGeometry } from "three/addons/geometries/RoundedBoxGeometry.js";
import type { PackArt } from "../components/LandingClient";
import type { FoundKey, HeroLabel } from "../data/content";
import type { DemoProduct } from "../data/fixtures";
import { demoBus } from "../lib/bus";
import {
  BOX_H,
  BOX_W,
  backLabel,
  CRIMP,
  endArt,
  type Fonts,
  type FrontArt,
  frontArt,
  glowArt,
  grainArt,
  INK,
  inkPoints,
  loadFonts,
  loadPhotos,
  PAPER,
  type Photos,
  plainBack,
  shadowArt,
  sideArt,
  wrapArt,
} from "./textures";

gsap.registerPlugin(ScrollTrigger);

// One WebGL canvas for the whole page (fixed, under the header, above the
// sections, pointer-events: none). It draws two views with the scissor
// test, each into the rectangle of its DOM anchor:
//   hero  [data-lp-gl="hero"]  the Sugar Free pack's scroll story
//   demo  [data-lp-gl="demo"]  the four example packs on a turntable
// Rendering stops while neither anchor is on screen or the tab is hidden.
// Loaded only on wide, fine-pointer screens with motion allowed; it renders
// labels and positions, never a verdict.

const FOUND_ORDER: FoundKey[] = ["maltodextrin", "palm", "salt"];
const GOLD = new THREE.Color("#f2c14e");
const INK_C = new THREE.Color(INK);
const clamp01 = (v: number) => Math.min(1, Math.max(0, v));
const ease = (t: number) =>
  t < 0.5 ? 4 * t * t * t : 1 - (-2 * t + 2) ** 3 / 2;

type View = {
  anchor: HTMLElement;
  scene: THREE.Scene;
  camera: THREE.PerspectiveCamera;
  visible: boolean;
  update: (t: number, dt: number, rect: DOMRect) => void;
};

/** Studio lighting: a soft key from the upper left, a fill and a rim. */
function lights(scene: THREE.Scene) {
  scene.add(new THREE.HemisphereLight(0xfff8ee, 0x6b5a48, 0.75));
  const key = new THREE.DirectionalLight(0xfff4e6, 2.0);
  key.position.set(-3.5, 4.5, 6);
  scene.add(key);
  const fill = new THREE.DirectionalLight(0xeef3ff, 0.7);
  fill.position.set(5, 0.5, 4);
  scene.add(fill);
  const rim = new THREE.DirectionalLight(0xffffff, 1.1);
  rim.position.set(2, 3, -5);
  scene.add(rim);
}

/**
 * One face of a pillow pouch (flow-wrap): it bulges in the middle, is
 * pinched at the sides and lies flat in the crimp seals at the top and the
 * bottom. The back is the same face turned round.
 */
function pillowGeometry(w: number, h: number, depth: number, seal: number) {
  const geo = new THREE.PlaneGeometry(w, h, 40, 64);
  const pos = geo.attributes.position as THREE.BufferAttribute;
  const sf = seal / h;
  for (let i = 0; i < pos.count; i++) {
    const u = pos.getX(i) / w + 0.5;
    const v = pos.getY(i) / h + 0.5;
    const inner = clamp01((v - sf) / (1 - 2 * sf));
    const by = inner > 0 && inner < 1 ? Math.sin(Math.PI * inner) ** 0.35 : 0;
    const bx = Math.sin(Math.PI * u) ** 0.5;
    pos.setX(i, pos.getX(i) * (1 - 0.05 * Math.sin(Math.PI * inner)));
    pos.setZ(i, (depth / 2) * bx * by);
  }
  geo.computeVertexNormals();
  return geo;
}

function createStage(
  label: HeroLabel,
  packs: PackArt[],
  fonts: Fonts,
  photos: Photos,
) {
  const main = document.querySelector<HTMLElement>("main.lp");
  const heroAnchor = document.querySelector<HTMLElement>('[data-lp-gl="hero"]');
  const demoAnchor = document.querySelector<HTMLElement>('[data-lp-gl="demo"]');
  const heroSection = document.querySelector<HTMLElement>("[data-lp-hero]");
  if (!main || !heroAnchor || !demoAnchor || !heroSection) return () => {};

  const canvas = document.createElement("canvas");
  canvas.className = "lp-gl";
  canvas.setAttribute("aria-hidden", "true");
  main.append(canvas);
  const renderer = new THREE.WebGLRenderer({
    canvas,
    antialias: true,
    alpha: true,
    powerPreference: "high-performance",
  });
  renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2));
  renderer.outputColorSpace = THREE.SRGBColorSpace;
  renderer.toneMapping = THREE.NeutralToneMapping;
  renderer.setClearColor(0x000000, 0);
  renderer.autoClear = false;
  const pmrem = new THREE.PMREMGenerator(renderer);
  const env = pmrem.fromScene(new RoomEnvironment(), 0.04).texture;
  const maxAniso = Math.min(16, renderer.capabilities.getMaxAnisotropy());
  const owned: { dispose: () => void }[] = [env, pmrem];
  /** Colour art is sRGB; finish and bump data stay linear. */
  const tex = (c: HTMLCanvasElement, srgb = true) => {
    const t = new THREE.CanvasTexture(c);
    t.colorSpace = srgb ? THREE.SRGBColorSpace : THREE.NoColorSpace;
    t.anisotropy = maxAniso;
    owned.push(t);
    return t;
  };
  const grain = tex(grainArt(), false);
  grain.wrapS = THREE.RepeatWrapping;
  grain.wrapT = THREE.RepeatWrapping;
  grain.repeat.set(5, 7);
  const shadowTex = tex(shadowArt(), false);

  /** Printed board: a satin laminate, glossier where the finish says so. */
  const printMat = (map: THREE.Texture, finish?: THREE.Texture) => {
    const m = new THREE.MeshPhysicalMaterial({
      map,
      roughness: finish ? 1 : 0.62,
      metalness: finish ? 1 : 0,
      roughnessMap: finish ?? null,
      metalnessMap: finish ?? null,
      clearcoat: finish ? 1 : 0.35,
      clearcoatMap: finish ?? null,
      clearcoatRoughness: 0.16,
      bumpMap: grain,
      bumpScale: 0.5,
    });
    owned.push(m);
    return m;
  };

  /**
   * A folding carton with creased (barely rounded) edges, printed on all six
   * faces. Returns the size of the printed front and back, which the
   * geometry's UVs spread over the flat face and half of each edge.
   */
  type Face = { id: PackArt["id"]; name: string; claim: string | null };
  // The demo's biscuit carton reuses the hero's front (same pack, same art).
  const fronts = new Map<string, FrontArt>();
  const frontFor = (p: Face, scale = 1, pouch = false) => {
    const key = `${p.id}|${p.name}|${p.claim}`;
    const front =
      fronts.get(key) ??
      frontArt(p.id, p.name, p.claim, fonts, photos[p.id], { scale, pouch });
    fronts.set(key, front);
    return front;
  };
  const carton = (
    p: Face,
    size: { w: number; h: number; d: number; r: number },
    back: HTMLCanvasElement,
    scale = 1,
  ) => {
    const front = frontFor(p, scale);
    const frontMat = printMat(tex(front.art), tex(front.finish, false));
    const sideMat = printMat(
      tex(sideArt(p.id, p.name, fonts, front.tone, size.d / size.h)),
    );
    const endMat = printMat(tex(endArt(front.tone, size.d / size.w)));
    const backMat = printMat(tex(back));
    const mesh = new THREE.Mesh(
      new RoundedBoxGeometry(size.w, size.h, size.d, 3, size.r),
      [sideMat, sideMat, endMat, endMat, frontMat, backMat],
    );
    const arc = (Math.PI * size.r) / 2 - 2 * size.r;
    return { mesh, Lw: size.w + arc, Lh: size.h + arc };
  };

  /** A soft shadow on an unseen floor, under a pack. */
  const contactShadow = () => {
    const m = new THREE.Mesh(
      new THREE.PlaneGeometry(1, 1).rotateX(-Math.PI / 2),
      new THREE.MeshBasicMaterial({
        map: shadowTex,
        color: 0x1a120a,
        transparent: true,
        depthWrite: false,
        toneMapped: false,
      }),
    );
    m.renderOrder = -1;
    return m;
  };

  const pointer = { x: -9999, y: -9999, nx: 0, ny: 0 };
  const onMove = (e: PointerEvent) => {
    pointer.x = e.clientX;
    pointer.y = e.clientY;
    pointer.nx = e.clientX / window.innerWidth - 0.5;
    pointer.ny = e.clientY / window.innerHeight - 0.5;
  };
  window.addEventListener("pointermove", onMove);

  const ctx = gsap.context(() => {}, main);
  const views: View[] = [];

  // ------------------------------------------------------------ hero pack
  {
    const scene = new THREE.Scene();
    scene.environment = env;
    scene.environmentIntensity = 0.55;
    lights(scene);
    const camera = new THREE.PerspectiveCamera(32, 1, 0.1, 100);
    camera.position.set(0, 0, 10);
    const W = 2.2;
    const H = 3.2;
    const D = 0.6;
    const R = 0.035;
    const pack = new THREE.Group();
    scene.add(pack);
    // Text is drawn at 1.5× so it stays sharp when the pack fills a 2×
    // screen; the back label's coordinates stay in logical px.
    const TEX_SCALE = 1.5;
    const face: Face = {
      id: "sf_biscuit",
      name: label.packName,
      claim: label.packClaim,
    };
    const back = backLabel(label, fonts, {
      scale: TEX_SCALE,
      tone: frontFor(face, TEX_SCALE).tone,
    });
    const box = carton(face, { w: W, h: H, d: D, r: R }, back.canvas);
    pack.add(box.mesh);
    const Wf = box.Lw;
    const Hf = box.Lh;
    const shadow = contactShadow();
    scene.add(shadow);

    // Canvas px on the back label → the pack's local coordinates.
    const lx = (px: number) => (0.5 - px / BOX_W) * Wf;
    const ly = (py: number) => (0.5 - py / BOX_H) * Hf;
    const zBack = -D / 2;
    const labelSpan = back.labelBottom - back.labelTop;

    // Scan beam and its glow.
    const beam = new THREE.Group();
    const line = new THREE.Mesh(
      new THREE.PlaneGeometry(Wf * 1.06, 0.022).rotateY(Math.PI),
      new THREE.MeshBasicMaterial({
        color: GOLD,
        transparent: true,
        blending: THREE.AdditiveBlending,
        depthWrite: false,
        toneMapped: false,
      }),
    );
    const glow = new THREE.Mesh(
      new THREE.PlaneGeometry(Wf * 1.3, 0.42).rotateY(Math.PI),
      new THREE.MeshBasicMaterial({
        map: tex(glowArt()),
        transparent: true,
        blending: THREE.AdditiveBlending,
        depthWrite: false,
        toneMapped: false,
      }),
    );
    beam.add(glow, line);
    beam.position.z = zBack - 0.02;
    beam.renderOrder = 4;
    pack.add(beam);

    // Highlighter boxes (multiply) and the patches that lift the words off.
    const hlMat = new THREE.MeshBasicMaterial({
      color: GOLD,
      transparent: true,
      depthWrite: false,
      toneMapped: false,
      blending: THREE.CustomBlending,
      blendEquation: THREE.AddEquation,
      blendSrc: THREE.DstColorFactor,
      blendDst: THREE.ZeroFactor,
      blendSrcAlpha: THREE.ZeroFactor,
      blendDstAlpha: THREE.OneFactor,
    });
    const paper = new THREE.Color(PAPER).multiply(GOLD);
    const patchMat = new THREE.MeshStandardMaterial({
      color: paper,
      roughness: 0.72,
      transparent: true,
      opacity: 0,
      depthWrite: false,
    });
    const unit = new THREE.PlaneGeometry(1, 1)
      .rotateY(Math.PI)
      .translate(-0.5, 0, 0);
    owned.push(unit, hlMat, patchMat);
    const boxes: { hl: THREE.Mesh; w: number; yN: number }[] = [];
    for (const m of back.marks) {
      for (const r of m.rects) {
        const w = (r.w / BOX_W) * Wf;
        const h = (r.h / BOX_H) * Hf;
        const hl = new THREE.Mesh(unit, hlMat);
        hl.position.set(lx(r.x), ly(r.y + r.h / 2), zBack - 0.004);
        hl.scale.set(0.0001, h, 1);
        hl.renderOrder = 2;
        const patch = new THREE.Mesh(unit, patchMat);
        patch.position.set(lx(r.x), ly(r.y + r.h / 2), zBack - 0.006);
        patch.scale.set(w, h, 1);
        patch.renderOrder = 3;
        pack.add(hl, patch);
        boxes.push({
          hl,
          w,
          yN: clamp01((r.y + r.h / 2 - back.labelTop) / labelSpan),
        });
      }
    }

    // Specks: the highlighted words' ink pixels.
    type Speck = {
      local: THREE.Vector3;
      mark: number;
      delay: number;
      ctrl: THREE.Vector3;
      o: THREE.Vector2;
      v: THREE.Vector2;
    };
    const specks: Speck[] = [];
    back.marks.forEach((m) => {
      const mi = FOUND_ORDER.indexOf(m.key);
      const pts = inkPoints(back.canvas, m.rects, 3, back.scale);
      const xs = pts.map((p) => p.x);
      const x0 = Math.min(...xs);
      const x1 = Math.max(...xs);
      const keep = Math.max(1, Math.ceil(pts.length / 600));
      pts.forEach((p, i) => {
        if (i % keep !== 0) return;
        specks.push({
          local: new THREE.Vector3(lx(p.x), ly(p.y), zBack - 0.012),
          mark: mi,
          delay:
            mi * 0.15 +
            ((p.x - x0) / Math.max(1, x1 - x0)) * 0.15 +
            Math.random() * 0.06,
          ctrl: new THREE.Vector3(
            (Math.random() - 0.5) * 1.2,
            0.5 + Math.random() * 1.1,
            1.2 + Math.random() * 1.4,
          ),
          o: new THREE.Vector2(),
          v: new THREE.Vector2(),
        });
      });
    });
    const n = specks.length;
    const pos = new Float32Array(n * 3);
    const alpha = new Float32Array(n);
    const size = new Float32Array(n);
    const color = new Float32Array(n * 3);
    const pGeo = new THREE.BufferGeometry();
    pGeo.setAttribute("position", new THREE.BufferAttribute(pos, 3));
    pGeo.setAttribute("aAlpha", new THREE.BufferAttribute(alpha, 1));
    pGeo.setAttribute("aSize", new THREE.BufferAttribute(size, 1));
    pGeo.setAttribute("aColor", new THREE.BufferAttribute(color, 3));
    const pMat = new THREE.ShaderMaterial({
      transparent: true,
      depthTest: false,
      depthWrite: false,
      uniforms: {
        uViewH: { value: 800 },
        uTan: { value: Math.tan(THREE.MathUtils.degToRad(16)) },
      },
      vertexShader: /* glsl */ `
        attribute float aAlpha; attribute float aSize; attribute vec3 aColor;
        uniform float uViewH; uniform float uTan;
        varying float vAlpha; varying vec3 vColor;
        void main() {
          vec4 mv = modelViewMatrix * vec4(position, 1.0);
          gl_Position = projectionMatrix * mv;
          gl_PointSize = aSize * uViewH / (2.0 * uTan * -mv.z);
          vAlpha = aAlpha; vColor = aColor;
        }`,
      fragmentShader: /* glsl */ `
        varying float vAlpha; varying vec3 vColor;
        void main() {
          float d = length(gl_PointCoord - 0.5);
          if (d > 0.5) discard;
          gl_FragColor = vec4(vColor, smoothstep(0.5, 0.3, d) * vAlpha);
          #include <colorspace_fragment>
        }`,
    });
    const points = new THREE.Points(pGeo, pMat);
    points.frustumCulled = false;
    points.renderOrder = 5;
    scene.add(points);

    // DOM pieces the timeline drives.
    const found = heroSection.querySelector<HTMLElement>("[data-lp-found]");
    const answer = heroSection.querySelector<HTMLElement>("[data-lp-answer]");
    const hint = heroSection.querySelector<HTMLElement>(".lp-hint");
    const stageItems = [
      ...heroSection.querySelectorAll<HTMLElement>(".lp-stages li"),
    ];
    const rows = FOUND_ORDER.map((k) =>
      heroSection.querySelector<HTMLElement>(`[data-found="${k}"]`),
    );
    const dots = FOUND_ORDER.map((k) =>
      heroSection.querySelector<HTMLElement>(`[data-found-dot="${k}"]`),
    );

    const st = {
      flip: 0,
      zoom: 0,
      scan: 0,
      beam: 0,
      form: 0,
      slide: 0,
      scatter: 0,
    };
    const intro = { rot: -1.75, scale: 0.6 };
    const delay = main.hasAttribute("data-intro") ? 1.15 : 0.1;
    let stage = 0;
    const setStage = (s: number) => {
      if (s === stage) return;
      stage = s;
      stageItems.forEach((li, k) => {
        li.classList.toggle("on", k === s);
      });
    };

    ctx.add(() => {
      gsap.to(intro, {
        rot: 0,
        scale: 1,
        duration: 1.4,
        delay,
        ease: "expo.out",
      });
      if (found) gsap.set(found, { autoAlpha: 0, y: 24 });
      if (answer) gsap.set(answer, { autoAlpha: 0, y: 50 });
      gsap.set(rows, { opacity: 0 });
      const tl = gsap.timeline({ defaults: { ease: "none" } });
      tl.to(st, { flip: 1, zoom: 1, duration: 2.4, ease: "power2.inOut" }, 0)
        .to(st, { beam: 1, duration: 0.2 }, 2.5)
        .to(st, { scan: 1, duration: 2, ease: "power1.inOut" }, 2.6)
        .to(st, { beam: 0, duration: 0.2 }, 4.5)
        .to(st, { form: 1, duration: 0.4 }, 4.6)
        .to(st, { slide: 1, duration: 0.7, ease: "power2.inOut" }, 5)
        .to(
          found ?? {},
          { autoAlpha: 1, y: 0, duration: 0.5, ease: "power2.out" },
          5.2,
        )
        .to(st, { scatter: 1, duration: 2.6 }, 5.6)
        .to(
          answer ?? {},
          { autoAlpha: 1, y: 0, duration: 0.8, ease: "power3.out" },
          8.4,
        )
        .to({}, { duration: 0.8 });
      if (hint) tl.to(hint, { autoAlpha: 0, duration: 0.3 }, 0);
      ScrollTrigger.create({
        trigger: heroSection,
        start: "top top",
        end: () => `+=${window.innerHeight * 3}`,
        pin: true,
        pinSpacer: heroSection.parentElement?.hasAttribute(
          "data-lp-hero-spacer",
        )
          ? heroSection.parentElement
          : undefined,
        scrub: 0.8,
        animation: tl,
        refreshPriority: 10,
        onUpdate: () => {
          const time = tl.time();
          setStage(time < 0.25 ? 0 : time < 2.5 ? 1 : time < 8.3 ? 2 : 3);
        },
      });
    });

    let mx = 0;
    let my = 0;
    const tmp = new THREE.Vector3();
    const ndc = new THREE.Vector3();
    const targets = FOUND_ORDER.map(() => new THREE.Vector3());
    const toWorld = (
      sx: number,
      sy: number,
      rect: DOMRect,
      out: THREE.Vector3,
    ) => {
      ndc.set(
        ((sx - rect.left) / rect.width) * 2 - 1,
        -((sy - rect.top) / rect.height) * 2 + 1,
        0.5,
      );
      ndc.unproject(camera).sub(camera.position).normalize();
      const dist = -camera.position.z / ndc.z;
      out.copy(camera.position).addScaledVector(ndc, dist);
    };

    views.push({
      anchor: heroAnchor,
      scene,
      camera,
      visible: true,
      update(t, dt, rect) {
        mx += (pointer.nx - mx) * 0.06;
        my += (pointer.ny - my) * 0.06;
        const halfW =
          camera.position.z *
          Math.tan(THREE.MathUtils.degToRad(16)) *
          camera.aspect;
        pack.rotation.y =
          -0.35 * (1 - st.flip) + st.flip * Math.PI + intro.rot + mx * 0.45;
        pack.rotation.x = my * 0.25 + Math.sin(t * 0.8) * 0.035;
        pack.rotation.z = Math.sin(t * 0.6) * 0.02;
        pack.position.x = -halfW * 0.5 * ease(st.slide);
        pack.position.y = Math.sin(t * 1.1) * 0.07;
        pack.scale.setScalar(
          (1 + 0.22 * st.zoom - 0.27 * st.slide) * intro.scale,
        );
        pack.updateMatrixWorld();

        // The contact shadow: the pack's footprint as it turns, softer and
        // lighter as it floats up.
        const sc = pack.scale.x;
        const cy = Math.abs(Math.cos(pack.rotation.y));
        const sy = Math.abs(Math.sin(pack.rotation.y));
        shadow.position.set(pack.position.x, -(H / 2) * sc - 0.16, 0);
        shadow.scale.set(
          (cy * W + sy * D) * sc * 1.25,
          1,
          (sy * W + cy * D) * sc * 1.9,
        );
        (shadow.material as THREE.MeshBasicMaterial).opacity =
          (0.62 - pack.position.y * 1.6) * intro.scale;

        // Beam and highlights follow the scan.
        beam.visible = st.beam > 0.01;
        beam.position.y = THREE.MathUtils.lerp(
          ly(back.labelTop),
          ly(back.labelBottom),
          st.scan,
        );
        (line.material as THREE.MeshBasicMaterial).opacity = st.beam;
        (glow.material as THREE.MeshBasicMaterial).opacity = st.beam * 0.7;
        for (const b of boxes) {
          const p = clamp01((st.scan - b.yN) / 0.08);
          b.hl.scale.x = Math.max(0.0001, b.w * p);
          b.hl.visible = p > 0;
        }
        patchMat.opacity = st.form;

        // Specks.
        points.visible = st.form > 0.001;
        if (!points.visible) return;
        pMat.uniforms.uViewH.value = rect.height * renderer.getPixelRatio();
        FOUND_ORDER.forEach((_, i) => {
          const d = dots[i];
          if (!d) return;
          const r = d.getBoundingClientRect();
          toWorld(
            r.left + r.width / 2,
            r.top + r.height / 2,
            rect,
            targets[i] as THREE.Vector3,
          );
        });
        const worldPerPx =
          (2 * camera.position.z * Math.tan(THREE.MathUtils.degToRad(16))) /
          rect.height;
        for (let i = 0; i < n; i++) {
          const s = specks[i] as Speck;
          const start = tmp.copy(s.local).applyMatrix4(pack.matrixWorld);
          const tt = clamp01((st.scatter - s.delay) / 0.45);
          const e = ease(tt);
          const target = targets[s.mark] ?? start;
          const cx = (start.x + target.x) / 2 + s.ctrl.x;
          const cy = (start.y + target.y) / 2 + s.ctrl.y;
          const cz = (start.z + target.z) / 2 + s.ctrl.z;
          const a = (1 - e) * (1 - e);
          const b = 2 * (1 - e) * e;
          const c = e * e;
          let x = a * start.x + b * cx + c * target.x;
          let y = a * start.y + b * cy + c * target.y;
          const z = a * start.z + b * cz + c * target.z;
          // The cursor pushes nearby specks; a spring brings them back.
          ndc.set(x, y, z).project(camera);
          const sx = rect.left + ((ndc.x + 1) / 2) * rect.width;
          const sy = rect.top + ((1 - ndc.y) / 2) * rect.height;
          const dx = sx - pointer.x;
          const dy = sy - pointer.y;
          const d = Math.hypot(dx, dy);
          if (d < 95 && d > 0.01) {
            const f = (1 - d / 95) ** 2 * 2600 * worldPerPx * dt;
            s.v.x += (dx / d) * f;
            s.v.y -= (dy / d) * f;
          }
          s.v.x += (-s.o.x * 70 - s.v.x * 9) * dt;
          s.v.y += (-s.o.y * 70 - s.v.y * 9) * dt;
          s.o.x += s.v.x * dt;
          s.o.y += s.v.y * dt;
          x += s.o.x;
          y += s.o.y;
          pos[i * 3] = x;
          pos[i * 3 + 1] = y;
          pos[i * 3 + 2] = z;
          alpha[i] = st.form * (tt < 0.85 ? 1 : 1 - (tt - 0.85) / 0.15);
          size[i] =
            0.012 * (1 + 1.3 * Math.sin(Math.PI * e)) * (tt > 0.85 ? 0.6 : 1);
          const col = tmp.set(
            INK_C.r + (GOLD.r - INK_C.r) * e,
            INK_C.g + (GOLD.g - INK_C.g) * e,
            INK_C.b + (GOLD.b - INK_C.b) * e,
          );
          color[i * 3] = col.x;
          color[i * 3 + 1] = col.y;
          color[i * 3 + 2] = col.z;
        }
        for (const k of ["position", "aAlpha", "aSize", "aColor"]) {
          (pGeo.getAttribute(k) as THREE.BufferAttribute).needsUpdate = true;
        }
        // Each finding appears as its specks land.
        FOUND_ORDER.forEach((_, i) => {
          const row = rows[i];
          if (row)
            row.style.opacity = String(
              clamp01((st.scatter - (i * 0.15 + 0.42)) / 0.12),
            );
        });
      },
    });
  }

  // ------------------------------------------------------------ demo turntable
  {
    const scene = new THREE.Scene();
    scene.environment = env;
    scene.environmentIntensity = 0.6;
    lights(scene);
    const RING = 4.2;
    const camera = new THREE.PerspectiveCamera(30, 1, 0.1, 100);
    camera.position.set(0, 0.25, RING + 7.4);
    camera.lookAt(0, 0, RING);
    const table = new THREE.Group();
    scene.add(table);
    const holders: THREE.Group[] = [];
    const STEP = (Math.PI * 2) / Math.max(1, packs.length);

    const pouch = (p: PackArt, w: number, h: number, depth: number) => {
      const g = new THREE.Group();
      const front = frontFor(p, 1, true);
      const seal = (h * CRIMP) / BOX_H;
      const geo = pillowGeometry(w, h, depth, seal);
      const f = new THREE.Mesh(
        geo,
        printMat(tex(front.art), tex(front.finish, false)),
      );
      const b = new THREE.Mesh(
        geo.clone().rotateY(Math.PI),
        printMat(tex(plainBack(p.id, front.tone, true))),
      );
      g.add(f, b);
      return g;
    };
    const metal = new THREE.MeshPhysicalMaterial({
      color: "#c9ccd1",
      metalness: 1,
      roughness: 0.3,
      bumpMap: grain,
      bumpScale: 0.3,
    });
    owned.push(metal);
    const round = (p: PackArt, kind: "can" | "tub") => {
      const g = new THREE.Group();
      const can = kind === "can";
      const aspect = can
        ? (2 * Math.PI * 0.95) / 2.9
        : (2 * Math.PI * 1.18) / 1.7;
      const label = new THREE.MeshPhysicalMaterial({
        map: tex(wrapArt(p.id, p.name, fonts, photos[p.id], aspect)),
        roughness: can ? 0.32 : 0.45,
        metalness: can ? 0.45 : 0,
        clearcoat: can ? 0.8 : 0.5,
        clearcoatRoughness: 0.12,
      });
      owned.push(label);
      if (can) {
        g.add(
          new THREE.Mesh(
            new THREE.CylinderGeometry(0.95, 0.95, 2.9, 96, 1, true, Math.PI),
            label,
          ),
        );
        const top = new THREE.Mesh(
          new THREE.CylinderGeometry(0.86, 0.95, 0.16, 96),
          metal,
        );
        top.position.y = 1.53;
        const bottom = new THREE.Mesh(
          new THREE.CylinderGeometry(0.95, 0.84, 0.16, 96),
          metal,
        );
        bottom.position.y = -1.53;
        g.add(top, bottom);
      } else {
        g.add(
          new THREE.Mesh(
            new THREE.CylinderGeometry(1.3, 1.05, 1.7, 96, 1, true, Math.PI),
            label,
          ),
        );
        const lid = new THREE.Mesh(
          new THREE.CylinderGeometry(1.36, 1.34, 0.16, 96),
          new THREE.MeshPhysicalMaterial({
            color: "#2f5fa8",
            roughness: 0.35,
            clearcoat: 0.6,
            clearcoatRoughness: 0.2,
          }),
        );
        lid.position.y = 0.93;
        const base = new THREE.Mesh(
          new THREE.CircleGeometry(1.05, 96).rotateX(Math.PI / 2),
          new THREE.MeshStandardMaterial({ color: "#f7f6f1", roughness: 0.6 }),
        );
        base.position.y = -0.85;
        g.add(lid, base);
      }
      return g;
    };
    const build: Record<DemoProduct, (p: PackArt) => THREE.Group> = {
      sf_biscuit: (p) => {
        const g = new THREE.Group();
        const tone = frontFor(p, 1.5).tone;
        const size = { w: 2.2, h: 3.2, d: 0.6, r: 0.035 };
        g.add(carton(p, size, plainBack(p.id, tone)).mesh);
        return g;
      },
      namkeen: (p) => pouch(p, 2.3, 3.25, 0.62),
      cola: (p) => round(p, "can"),
      curd: (p) => round(p, "tub"),
    };
    const foot = new THREE.Box3();
    const footSize = new THREE.Vector3();
    packs.forEach((p, i) => {
      const holder = new THREE.Group();
      const angle = i * STEP;
      holder.position.set(Math.sin(angle) * RING, 0, Math.cos(angle) * RING);
      holder.rotation.y = angle;
      const obj = build[p.id](p);
      holder.add(obj);
      foot.setFromObject(obj).getSize(footSize);
      const shadow = contactShadow();
      shadow.position.y = -footSize.y / 2 - 0.14;
      shadow.scale.set(footSize.x * 1.35, 1, Math.max(footSize.z, 0.6) * 2.2);
      (shadow.material as THREE.MeshBasicMaterial).opacity = 0.55;
      holder.add(shadow);
      table.add(holder);
      holders.push(obj);
    });
    let angle = -demoBus.index * STEP;
    table.rotation.y = angle;
    let front = demoBus.index;
    const off = demoBus.on((index, dir) => {
      angle -= dir * STEP;
      front = index;
      gsap.to(table.rotation, {
        y: angle,
        duration: 1.15,
        ease: "power3.inOut",
      });
      const obj = holders[index];
      if (obj)
        gsap.fromTo(
          obj.scale,
          { x: 0.86, y: 0.86, z: 0.86 },
          { x: 1, y: 1, z: 1, duration: 1.1, ease: "elastic.out(1,0.55)" },
        );
    });
    owned.push({ dispose: off });

    let mx = 0;
    let my = 0;
    views.push({
      anchor: demoAnchor,
      scene,
      camera,
      visible: false,
      update(t) {
        mx += (pointer.nx - mx) * 0.05;
        my += (pointer.ny - my) * 0.05;
        holders.forEach((obj, i) => {
          const isFront = i === front;
          obj.rotation.y =
            Math.sin(t * 0.6 + i) * 0.22 + (isFront ? mx * 0.5 : 0) - 0.2;
          obj.rotation.x =
            (isFront ? my * 0.2 : 0) + Math.sin(t * 0.7 + i) * 0.03;
          obj.position.y = Math.sin(t * 1.05 + i * 1.3) * 0.08;
        });
      },
    });
  }

  // ------------------------------------------------------------ loop
  const io = new IntersectionObserver(
    (entries) => {
      for (const e of entries) {
        const v = views.find((x) => x.anchor === e.target);
        if (v) v.visible = e.isIntersecting;
      }
    },
    { rootMargin: "100px" },
  );
  for (const v of views) io.observe(v.anchor);

  const size = () => {
    renderer.setSize(canvas.clientWidth, canvas.clientHeight, false);
  };
  size();
  window.addEventListener("resize", size);

  // gsap's ticker passes (time in s, delta in ms).
  let elapsed = 0;
  let cleared = false;
  const frame = (_time: number, deltaMs: number) => {
    const dt = Math.min(deltaMs / 1000, 1 / 20);
    elapsed += dt;
    const active = !document.hidden && views.some((v) => v.visible);
    if (!active) {
      if (!cleared) {
        renderer.setScissorTest(false);
        renderer.clear();
        cleared = true;
      }
      return;
    }
    cleared = false;
    const t = elapsed;
    const vh = canvas.clientHeight;
    renderer.setScissorTest(false);
    renderer.clear();
    renderer.setScissorTest(true);
    for (const v of views) {
      if (!v.visible) continue;
      const r = v.anchor.getBoundingClientRect();
      if (r.bottom < 0 || r.top > vh || r.width < 2 || r.height < 2) continue;
      v.camera.aspect = r.width / r.height;
      v.camera.updateProjectionMatrix();
      v.update(t, dt, r);
      const y = vh - r.bottom;
      renderer.setViewport(r.left, y, r.width, r.height);
      renderer.setScissor(r.left, y, r.width, r.height);
      renderer.render(v.scene, v.camera);
    }
  };
  gsap.ticker.add(frame);
  document.documentElement.classList.add("lp-3d");
  ScrollTrigger.sort();
  ScrollTrigger.refresh();

  return () => {
    gsap.ticker.remove(frame);
    io.disconnect();
    window.removeEventListener("resize", size);
    window.removeEventListener("pointermove", onMove);
    ctx.revert();
    document.documentElement.classList.remove("lp-3d");
    for (const v of views) {
      v.scene.traverse((o) => {
        const mesh = o as THREE.Mesh;
        mesh.geometry?.dispose();
        const mats = Array.isArray(mesh.material)
          ? mesh.material
          : [mesh.material];
        for (const m of mats) {
          if (!m) continue;
          (m as THREE.MeshStandardMaterial).map?.dispose();
          m.dispose();
        }
      });
    }
    for (const o of owned) o.dispose();
    renderer.dispose();
    renderer.forceContextLoss();
    canvas.remove();
    ScrollTrigger.refresh();
  };
}

/** The 3D stage island. Mounted by LandingClient only where it should run. */
export default function Stage({
  label,
  packs,
}: {
  label: HeroLabel;
  packs: PackArt[];
}) {
  useEffect(() => {
    let cancelled = false;
    let dispose = () => {};
    // Let the page paint first: building the scene blocks the main thread
    // for a moment, and the hero copy's CSS entrance only starts (and then
    // runs on the compositor) once a frame has been committed.
    const painted = new Promise<void>((resolve) =>
      requestAnimationFrame(() => requestAnimationFrame(() => resolve())),
    );
    Promise.all([loadFonts(), loadPhotos(), painted]).then(
      ([fonts, photos]) => {
        if (cancelled) return;
        try {
          dispose = createStage(label, packs, fonts, photos);
        } catch {
          // No WebGL: the static hero stays, which is complete on its own.
          document.documentElement.classList.remove("lp-3d");
        }
      },
    );
    return () => {
      cancelled = true;
      dispose();
    };
  }, [label, packs]);
  return null;
}
