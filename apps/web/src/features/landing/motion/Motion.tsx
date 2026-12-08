"use client";

import gsap from "gsap";
import { ScrollTrigger } from "gsap/ScrollTrigger";
import { SplitText } from "gsap/SplitText";
import Lenis from "lenis";
import { useEffect } from "react";
import { FINE_POINTER, REDUCED_MOTION } from "../lib/intro";
import { getLenis, setLenis } from "./lenis";

gsap.registerPlugin(ScrollTrigger, SplitText);

// One orchestrated moment per section (the hero's lives in Stage.tsx):
//   steps    the cards drop and stack (pinned)
//   claims   the cards travel sideways (pinned, wide screens)
//   portal   zoom through the "O" (or a circle in hi/mr) into the deep
//            section, whose heading lines then rise
//   trust    the page background turns deep green
//   kitchen  the packs are set down on the counter
// plus smooth scroll (Lenis), the scanner cursor, tilt and magnetic buttons.
// With reduced motion: none of it, only the header state toggles.
// Everything is created inside gsap.context / gsap.matchMedia and reverted
// on unmount, so React StrictMode's double mount leaves nothing behind.

const NAV = () =>
  Number.parseFloat(
    getComputedStyle(document.documentElement).fontSize || "16",
  ) * 4.5;

function setFlag(el: HTMLElement, name: string, on: boolean) {
  if (on) el.setAttribute(name, "");
  else el.removeAttribute(name);
}

function steps(main: HTMLElement) {
  const section = main.querySelector<HTMLElement>("[data-lp-steps]");
  if (!section) return;
  const pin = section.querySelector<HTMLElement>(".lp-steps-pin");
  const cards = gsap.utils.toArray<HTMLElement>("[data-step]", section);
  if (!pin || cards.length < 2) return;
  section.classList.add("is-stacked");
  gsap.set(pin, { overflow: "hidden" });
  const rot = [-1.2, 1.4, -0.6];
  gsap.set(cards[0] as HTMLElement, {
    rotate: rot[0],
    transformOrigin: "50% 100%",
  });
  const tl = gsap.timeline({
    defaults: { ease: "none" },
    scrollTrigger: {
      trigger: section,
      start: "top top",
      end: () => `+=${window.innerHeight * 1.7}`,
      pin: true,
      scrub: 0.6,
      refreshPriority: 3,
      invalidateOnRefresh: true,
    },
  });
  cards.slice(1).forEach((card, i) => {
    const under = cards.slice(0, i + 1);
    tl.fromTo(
      card,
      // Starts fully above the screen, whatever the card's height.
      { y: () => -window.innerHeight * 1.25, rotate: -9 },
      { y: 0, rotate: rot[i + 1] ?? 0, duration: 1, ease: "power2.in" },
    )
      // The pile settles under the new page.
      .to(
        under,
        {
          scale: (k: number) => 0.955 - (under.length - 1 - k) * 0.03,
          y: (k: number) => -14 * (under.length - k),
          duration: 0.35,
          ease: "power2.out",
        },
        ">-0.08",
      )
      .to({}, { duration: 0.35 });
  });
}

function claims(main: HTMLElement) {
  const section = main.querySelector<HTMLElement>("[data-lp-claims]");
  const track = section?.querySelector<HTMLElement>("[data-lp-htrack]");
  const head = section?.querySelector<HTMLElement>(".lp-claims-head");
  if (!section || !track || !head) return;
  // Pinned only when the heading and the cards fit the screen height;
  // otherwise the cards stay a normal swipeable row.
  section.classList.add("is-pinned");
  // Pinned, the section's top padding is the fixed header's height.
  const nav = Number.parseFloat(getComputedStyle(section).paddingTop) || 0;
  const needed =
    track.getBoundingClientRect().bottom - head.getBoundingClientRect().top;
  if (needed > window.innerHeight - nav - 16) {
    section.classList.remove("is-pinned");
    return;
  }
  const distance = () => Math.max(0, track.scrollWidth - window.innerWidth);
  gsap.to(track, {
    x: () => -distance(),
    ease: "none",
    scrollTrigger: {
      trigger: section,
      start: "top top",
      end: () => `+=${distance() * 1.3}`,
      pin: true,
      scrub: 0.8,
      refreshPriority: 2,
      invalidateOnRefresh: true,
    },
  });
  return () => section.classList.remove("is-pinned");
}

function portal(main: HTMLElement) {
  const section = main.querySelector<HTMLElement>("[data-lp-portal]");
  const pin = section?.querySelector<HTMLElement>(".lp-portal-pin");
  const word = section?.querySelector<HTMLElement>("[data-portal-word]");
  if (!section || !pin || !word) return;
  section.classList.add("is-pinned");
  const span = () => Math.hypot(window.innerWidth, window.innerHeight);
  const tl = gsap.timeline({
    defaults: { ease: "none" },
    scrollTrigger: {
      trigger: section,
      start: "top top",
      end: () => `+=${window.innerHeight * 1.5}`,
      pin: true,
      scrub: 0.6,
      refreshPriority: 1,
      invalidateOnRefresh: true,
      onUpdate: (s) => pin.classList.toggle("is-deep", s.progress > 0.97),
    },
  });
  const o = word.querySelector<HTMLElement>("[data-portal-o]");
  const disc = word.querySelector<HTMLElement>("[data-portal-disc]");
  const base = word.querySelector<HTMLElement>("[data-portal-base]");
  if (section.dataset.mode === "o" && o && disc && base) {
    // Find the counter of the "O" with the word at rest: its centre is the
    // glyph's centre above the baseline (canvas text metrics).
    let counter = 1;
    const measure = () => {
      gsap.set(word, { clearProps: "transform" });
      const wr = word.getBoundingClientRect();
      const or = o.getBoundingClientRect();
      const baseline = base.getBoundingClientRect().top;
      const cs = getComputedStyle(word);
      const ctx = document.createElement("canvas").getContext("2d");
      let asc = or.height * 0.36;
      let glyph = or.width;
      if (ctx) {
        ctx.font = `${cs.fontWeight} ${cs.fontSize} ${cs.fontFamily}`;
        const m = ctx.measureText(o.firstChild?.textContent ?? "O");
        asc = m.actualBoundingBoxAscent - m.actualBoundingBoxDescent;
        glyph = m.actualBoundingBoxRight + m.actualBoundingBoxLeft;
      }
      const cx = or.left + or.width / 2;
      const cy = baseline - asc / 2;
      counter = Math.max(8, glyph * 0.17);
      gsap.set(disc, {
        left: cx - or.left,
        top: cy - or.top,
        width: counter * 2.4,
      });
      gsap.set(word, {
        transformOrigin: `${cx - wr.left}px ${cy - wr.top}px`,
      });
    };
    measure();
    ScrollTrigger.addEventListener("refreshInit", measure);
    tl.fromTo(
      word,
      { scale: 1 },
      {
        scale: () => (span() / counter) * 0.75,
        duration: 1,
        ease: "power3.in",
      },
      0,
    ).fromTo(
      disc,
      { scale: 0 },
      { scale: 1, duration: 0.45, ease: "power2.in" },
      0.5,
    );
    return () => {
      ScrollTrigger.removeEventListener("refreshInit", measure);
      section.classList.remove("is-pinned");
    };
  }
  const circle = section.querySelector<HTMLElement>("[data-portal-circle]");
  if (circle) {
    tl.fromTo(word, { scale: 1 }, { scale: 1.3, duration: 1 }, 0).fromTo(
      circle,
      { scale: 0 },
      { scale: () => (span() / 12) * 1.08, duration: 1, ease: "power2.in" },
      0,
    );
  }
  return () => section.classList.remove("is-pinned");
}

function trustHeading(main: HTMLElement) {
  const h = main.querySelector<HTMLElement>("[data-lp-split]");
  if (!h) return;
  const split = SplitText.create(h, {
    type: "lines",
    mask: "lines",
    linesClass: "lp-split-line",
  });
  gsap.from(split.lines, {
    yPercent: 110,
    duration: 1.1,
    stagger: 0.1,
    ease: "expo.out",
    scrollTrigger: { trigger: h, start: "top 80%" },
  });
  return () => split.revert();
}

/** The kitchen packs are set down on the counter, back row first. */
function kitchen(main: HTMLElement) {
  const scene = main.querySelector<HTMLElement>(".lp-kitchen-scene");
  if (!scene) return;
  gsap.from(gsap.utils.toArray<HTMLElement>(".lp-kpack-img", scene), {
    yPercent: -14,
    autoAlpha: 0,
    duration: 0.9,
    stagger: 0.08,
    ease: "power3.out",
    scrollTrigger: { trigger: scene, start: "top 78%", once: true },
  });
}

function tiltAndMagnet() {
  const off: (() => void)[] = [];
  for (const el of gsap.utils.toArray<HTMLElement>("[data-tilt]")) {
    const rx = gsap.quickTo(el, "rotationX", { duration: 0.5, ease: "power3" });
    const ry = gsap.quickTo(el, "rotationY", { duration: 0.5, ease: "power3" });
    gsap.set(el, { transformPerspective: 900 });
    const move = (e: PointerEvent) => {
      const r = el.getBoundingClientRect();
      ry(((e.clientX - r.left) / r.width - 0.5) * 9);
      rx(-((e.clientY - r.top) / r.height - 0.5) * 9);
    };
    const leave = () => {
      gsap.to(el, {
        rotationX: 0,
        rotationY: 0,
        duration: 0.9,
        ease: "elastic.out(1,0.5)",
      });
    };
    el.addEventListener("pointermove", move);
    el.addEventListener("pointerleave", leave);
    off.push(() => {
      el.removeEventListener("pointermove", move);
      el.removeEventListener("pointerleave", leave);
    });
  }
  for (const el of gsap.utils.toArray<HTMLElement>("[data-magnetic]")) {
    const label = el.querySelector<HTMLElement>(":scope > span");
    const move = (e: PointerEvent) => {
      const r = el.getBoundingClientRect();
      const x = e.clientX - r.left - r.width / 2;
      const y = e.clientY - r.top - r.height / 2;
      gsap.to(el, { x: x * 0.25, y: y * 0.35, duration: 0.4, ease: "power3" });
      if (label) gsap.to(label, { x: x * 0.1, y: y * 0.14, duration: 0.4 });
    };
    const leave = () => {
      gsap.to(label ? [el, label] : el, {
        x: 0,
        y: 0,
        duration: 0.9,
        ease: "elastic.out(1,0.4)",
      });
    };
    el.addEventListener("pointermove", move);
    el.addEventListener("pointerleave", leave);
    off.push(() => {
      el.removeEventListener("pointermove", move);
      el.removeEventListener("pointerleave", leave);
      gsap.set(label ? [el, label] : el, { clearProps: "transform" });
    });
  }
  return () => {
    for (const f of off) f();
  };
}

function cursor(main: HTMLElement) {
  const root = document.documentElement;
  const el = document.createElement("div");
  el.className = "lp-cursor";
  el.setAttribute("aria-hidden", "true");
  const ring = document.createElement("span");
  ring.className = "lp-cursor-ring";
  el.append(ring);
  for (let i = 0; i < 4; i++) el.append(document.createElement("b"));
  main.append(el);
  root.classList.add("lp-cursor-on");
  const x = gsap.quickTo(el, "x", { duration: 0.28, ease: "power3" });
  const y = gsap.quickTo(el, "y", { duration: 0.28, ease: "power3" });
  const move = (e: PointerEvent) => {
    if (e.pointerType !== "mouse") return;
    el.classList.add("is-live");
    x(e.clientX);
    y(e.clientY);
    const t = e.target as Element | null;
    const scan = Boolean(t?.closest?.("[data-cursor='scan']"));
    el.classList.toggle("is-scan", scan);
    el.classList.toggle("is-link", !scan && Boolean(t?.closest?.("a, button")));
  };
  const out = () => el.classList.remove("is-live");
  window.addEventListener("pointermove", move);
  document.addEventListener("pointerleave", out);
  return () => {
    window.removeEventListener("pointermove", move);
    document.removeEventListener("pointerleave", out);
    root.classList.remove("lp-cursor-on");
    el.remove();
  };
}

export default function Motion() {
  useEffect(() => {
    const root = document.documentElement;
    const main = document.querySelector<HTMLElement>("main.lp");
    if (!main) return;
    root.classList.add("lp-motion");
    const reduce = window.matchMedia(REDUCED_MOTION).matches;

    // Smooth scroll, driven by GSAP's ticker so ScrollTrigger stays in step.
    let lenis: Lenis | null = null;
    const tick = (time: number) => lenis?.raf(time * 1000);
    if (!reduce) {
      lenis = new Lenis({ lerp: 0.1, autoRaf: false });
      lenis.on("scroll", ScrollTrigger.update);
      gsap.ticker.add(tick);
      gsap.ticker.lagSmoothing(0);
      setLenis(lenis);
    }

    // Same-page section links (/en#demo) glide instead of jumping.
    const onClick = (e: MouseEvent) => {
      const a = (e.target as Element | null)?.closest?.("a[href*='#']");
      if (!a || e.defaultPrevented || e.button !== 0 || e.metaKey || e.ctrlKey)
        return;
      const url = new URL((a as HTMLAnchorElement).href);
      if (url.pathname !== window.location.pathname || !url.hash) return;
      const target = document.getElementById(url.hash.slice(1));
      const l = getLenis();
      if (!target || !l) return;
      e.preventDefault();
      l.scrollTo(target, { offset: url.hash === "#hero" ? 0 : -NAV() });
      history.replaceState(null, "", url.hash);
    };
    document.addEventListener("click", onClick);

    const ctx = gsap.context(() => {
      ScrollTrigger.create({
        start: 40,
        end: "max",
        onToggle: (s) => setFlag(root, "data-lp-scrolled", s.isActive),
      });
      // The page turns deep green as the trust section arrives.
      ScrollTrigger.create({
        trigger: "#trust",
        start: () =>
          `top bottom+=${reduce ? -window.innerHeight * 0.3 : window.innerHeight * 0.3}`,
        end: "bottom 45%",
        onToggle: (s) => setFlag(root, "data-lp-deep", s.isActive),
      });
    }, main);

    const mm = gsap.matchMedia();
    mm.add(
      {
        motion: "(prefers-reduced-motion: no-preference)",
        wide: "(min-width: 768px)",
        fine: FINE_POINTER,
      },
      (c) => {
        const { motion, wide, fine } = c.conditions as Record<string, boolean>;
        if (!motion) return;
        const undo: (() => void)[] = [];
        steps(main);
        if (wide) {
          const u = claims(main);
          if (u) undo.push(u);
        }
        kitchen(main);
        const p = portal(main);
        if (p) undo.push(p);
        const s = trustHeading(main);
        if (s) undo.push(s);
        if (fine) {
          undo.push(tiltAndMagnet(), cursor(main));
        }
        ScrollTrigger.sort();
        ScrollTrigger.refresh();
        return () => {
          for (const f of undo) f();
          main.querySelector("[data-lp-steps]")?.classList.remove("is-stacked");
        };
      },
      main,
    );

    const refresh = () => ScrollTrigger.refresh();
    document.fonts?.ready.then(refresh);
    window.addEventListener("load", refresh);

    return () => {
      window.removeEventListener("load", refresh);
      document.removeEventListener("click", onClick);
      mm.revert();
      ctx.revert();
      gsap.ticker.remove(tick);
      lenis?.destroy();
      setLenis(null);
      root.classList.remove("lp-motion");
      root.removeAttribute("data-lp-scrolled");
      root.removeAttribute("data-lp-deep");
    };
  }, []);
  return null;
}
