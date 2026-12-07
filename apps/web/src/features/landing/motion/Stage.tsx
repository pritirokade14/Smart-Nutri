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
  type Fonts,
  frontArt,
  glowArt,
  INK,
  inkPoints,
  loadFonts,
  PAPER,
  plainBack,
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

function lights(scene: THREE.Scene) {
  scene.add(new THREE.AmbientLight(0xffffff, 1.1));
  const key = new THREE.DirectionalLight(0xffffff, 2.1);
  key.position.set(3, 4, 6);
  scene.add(key);
  const rim = new THREE.DirectionalLight(0xffffff, 0.9);
  rim.position.set(-4, -2, -3);
  scene.add(rim);
}

function createStage(label: HeroLabel, packs: PackArt[], fonts: Fonts) {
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
  renderer.setPixelRatio(Math.min(window.devicePixelRatio, 1.75));
  renderer.outputColorSpace = THREE.SRGBColorSpace;
  renderer.toneMapping = THREE.NeutralToneMapping;
  renderer.setClearColor(0x000000, 0);
  renderer.autoClear = false;
  const pmrem = new THREE.PMREMGenerator(renderer);
  const env = pmrem.fromScene(new RoomEnvironment(), 0.04).texture;
  const maxAniso = Math.min(8, renderer.capabilities.getMaxAnisotropy());
  const owned: { dispose: () => void }[] = [env, pmrem];
  const tex = (c: HTMLCanvasElement) => {
    const t = new THREE.CanvasTexture(c);
    t.colorSpace = THREE.SRGBColorSpace;
    t.anisotropy = maxAniso;
    owned.push(t);
    return t;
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
    scene.environmentIntensity = 0.35;
    lights(scene);
    const camera = new THREE.PerspectiveCamera(32, 1, 0.1, 100);
    camera.position.set(0, 0, 10);
    const W = 2.2;
    const H = 3.2;
    const D = 0.6;
    const R = 0.1;
    const Wf = W - 2 * R;
    const Hf = H - 2 * R;
    const pack = new THREE.Group();
    scene.add(pack);
    const body = new THREE.Mesh(
      new RoundedBoxGeometry(W, H, D, 5, R),
      new THREE.MeshStandardMaterial({ color: "#6b3a1e", roughness: 0.5 }),
    );
    pack.add(body);
    const front = new THREE.Mesh(
      new THREE.PlaneGeometry(Wf, Hf),
      new THREE.MeshStandardMaterial({
        map: tex(
          frontArt("sf_biscuit", label.packName, label.packClaim, fonts),
        ),
        roughness: 0.42,
      }),
    );
    front.position.z = D / 2 + 0.002;
    pack.add(front);
    const back = backLabel(label, fonts);
    const backGeo = new THREE.PlaneGeometry(Wf, Hf);
    backGeo.rotateY(Math.PI);
    const backMesh = new THREE.Mesh(
      backGeo,
      new THREE.MeshStandardMaterial({
        map: tex(back.canvas),
        roughness: 0.72,
      }),
    );
    backMesh.position.z = -D / 2 - 0.002;
    pack.add(backMesh);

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
      const pts = inkPoints(back.canvas, m.rects, 3);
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
    scene.environmentIntensity = 0.45;
    lights(scene);
    const RING = 4.2;
    const camera = new THREE.PerspectiveCamera(30, 1, 0.1, 100);
    camera.position.set(0, 0.25, RING + 7.4);
    camera.lookAt(0, 0, RING);
    const table = new THREE.Group();
    scene.add(table);
    const holders: THREE.Group[] = [];
    const STEP = (Math.PI * 2) / Math.max(1, packs.length);

    const box = (
      p: PackArt,
      w: number,
      h: number,
      d: number,
      r: number,
      side: string,
    ) => {
      const g = new THREE.Group();
      g.add(
        new THREE.Mesh(
          new RoundedBoxGeometry(w, h, d, 4, r),
          new THREE.MeshStandardMaterial({ color: side, roughness: 0.5 }),
        ),
      );
      const f = new THREE.Mesh(
        new THREE.PlaneGeometry(w - 2 * r, h - 2 * r),
        new THREE.MeshStandardMaterial({
          map: tex(frontArt(p.id, p.name, p.claim, fonts)),
          roughness: 0.42,
        }),
      );
      f.position.z = d / 2 + 0.002;
      const bGeo = new THREE.PlaneGeometry(w - 2 * r, h - 2 * r).rotateY(
        Math.PI,
      );
      const b = new THREE.Mesh(
        bGeo,
        new THREE.MeshStandardMaterial({
          map: tex(plainBack(p.id)),
          roughness: 0.6,
        }),
      );
      b.position.z = -d / 2 - 0.002;
      g.add(f, b);
      return g;
    };
    const metal = new THREE.MeshStandardMaterial({
      color: "#c9ccd1",
      metalness: 0.85,
      roughness: 0.28,
    });
    owned.push(metal);
    const round = (p: PackArt, kind: "can" | "tub") => {
      const g = new THREE.Group();
      const label = new THREE.MeshStandardMaterial({
        map: tex(wrapArt(p.id, p.name, fonts)),
        roughness: kind === "can" ? 0.3 : 0.55,
        metalness: kind === "can" ? 0.35 : 0,
      });
      if (kind === "can") {
        g.add(
          new THREE.Mesh(
            new THREE.CylinderGeometry(0.95, 0.95, 2.9, 64, 1, true, Math.PI),
            label,
          ),
        );
        const top = new THREE.Mesh(
          new THREE.CylinderGeometry(0.86, 0.95, 0.16, 64),
          metal,
        );
        top.position.y = 1.53;
        const bottom = new THREE.Mesh(
          new THREE.CylinderGeometry(0.95, 0.84, 0.16, 64),
          metal,
        );
        bottom.position.y = -1.53;
        g.add(top, bottom);
      } else {
        g.add(
          new THREE.Mesh(
            new THREE.CylinderGeometry(1.3, 1.05, 1.7, 64, 1, true, Math.PI),
            label,
          ),
        );
        const lid = new THREE.Mesh(
          new THREE.CylinderGeometry(1.36, 1.34, 0.16, 64),
          new THREE.MeshStandardMaterial({ color: "#2f5fa8", roughness: 0.4 }),
        );
        lid.position.y = 0.93;
        const base = new THREE.Mesh(
          new THREE.CircleGeometry(1.05, 64).rotateX(Math.PI / 2),
          new THREE.MeshStandardMaterial({ color: "#f7f6f1", roughness: 0.6 }),
        );
        base.position.y = -0.85;
        g.add(lid, base);
      }
      return g;
    };
    const build: Record<DemoProduct, (p: PackArt) => THREE.Group> = {
      sf_biscuit: (p) => box(p, 2.2, 3.2, 0.6, 0.1, "#6b3a1e"),
      namkeen: (p) => box(p, 2.3, 3.25, 0.36, 0.16, "#c8452b"),
      cola: (p) => round(p, "can"),
      curd: (p) => round(p, "tub"),
    };
    packs.forEach((p, i) => {
      const holder = new THREE.Group();
      const angle = i * STEP;
      holder.position.set(Math.sin(angle) * RING, 0, Math.cos(angle) * RING);
      holder.rotation.y = angle;
      const obj = build[p.id](p);
      holder.add(obj);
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
    Promise.all([loadFonts(), painted]).then(([fonts]) => {
      if (cancelled) return;
      try {
        dispose = createStage(label, packs, fonts);
      } catch {
        // No WebGL: the static hero stays, which is complete on its own.
        document.documentElement.classList.remove("lp-3d");
      }
    });
    return () => {
      cancelled = true;
      dispose();
    };
  }, [label, packs]);
  return null;
}
