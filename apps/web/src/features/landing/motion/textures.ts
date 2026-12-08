import type { FoundKey, HeroLabel } from "../data/content";
import type { DemoProduct } from "../data/fixtures";

// Pack artwork drawn on 2D canvases for the 3D stage. The words printed on a
// pack (name, claim, nutrition rows, ingredients) come from the fixture
// product and the i18n catalogue via props, and are always drawn here as
// vector text so they stay sharp; only the food photography is a bitmap
// (public/landing/pack, generated pack art of made-up, unbranded products).
// Nothing here is UI copy. The colours are print colours of the illustrated
// packs, not UI colours.

export const PAPER = "#fbf7ef";
export const INK = "#1d1d1b";

const ART: Record<
  DemoProduct,
  {
    base: string;
    band: string;
    ink: string;
    accent: string;
    /** Outline of the name on the photographic front. */
    stroke: string;
  }
> = {
  sf_biscuit: {
    base: "#8a5530",
    band: "#4a2612",
    ink: "#fff3dc",
    accent: "#d9a441",
    stroke: "#3b1c0c",
  },
  namkeen: {
    base: "#c8452b",
    band: "#8f1d12",
    ink: "#ffd84d",
    accent: "#2b1a12",
    stroke: "#5c0f08",
  },
  cola: {
    base: "#2a1512",
    band: "#c2272d",
    ink: "#fbeee2",
    accent: "#f2c14e",
    stroke: "#2a1512",
  },
  curd: {
    base: "#f7f6f1",
    band: "#2f5fa8",
    ink: "#16305e",
    accent: "#9cc3e8",
    stroke: "#ffffff",
  },
};

/** The food photograph printed on each pack, if it has one. */
export const PACK_PHOTO: Partial<Record<DemoProduct, string>> = {
  sf_biscuit: "/landing/pack/biscuit.webp",
  namkeen: "/landing/pack/namkeen.webp",
  curd: "/landing/pack/curd.webp",
};

export type Photo = HTMLImageElement | ImageBitmap;
export type Photos = Partial<Record<DemoProduct, Photo>>;

/** Loads the pack photos (same origin, so the canvases stay untainted). */
export async function loadPhotos(): Promise<Photos> {
  const entries = await Promise.all(
    (Object.entries(PACK_PHOTO) as [DemoProduct, string][]).map(
      async ([id, src]) => {
        try {
          const img = new Image();
          img.decoding = "async";
          img.src = src;
          await img.decode();
          return [id, img] as const;
        } catch {
          // The flat print stands in; the pack still reads.
          return [id, null] as const;
        }
      },
    ),
  );
  const out: Photos = {};
  for (const [id, img] of entries) if (img) out[id] = img;
  return out;
}

export type Fonts = { display: string; body: string };

/** Font stacks from the CSS variables next/font defined (self-hosted). */
export async function loadFonts(): Promise<Fonts> {
  const scope = document.querySelector(".forest") ?? document.documentElement;
  const cs = getComputedStyle(scope);
  const v = (name: string) => cs.getPropertyValue(name).trim();
  const deva = v("--font-deva");
  const display = [v("--font-jakarta"), deva, "sans-serif"]
    .filter(Boolean)
    .join(", ");
  const body = [v("--font-latin"), deva, "sans-serif"]
    .filter(Boolean)
    .join(", ");
  try {
    await Promise.all([
      document.fonts.load(`800 64px ${display}`),
      document.fonts.load(`500 40px ${body}`),
      document.fonts.load(`600 40px ${body}`, "अआ"),
    ]);
  } catch {
    // Fall back to whatever is loaded; the art still draws.
  }
  return { display, body };
}

/**
 * A canvas in logical units: everything is drawn at w × h and stored at
 * `scale` times that, so the hero pack's text stays sharp on 2× screens.
 */
function canvas(w: number, h: number, scale = 1) {
  const c = document.createElement("canvas");
  c.width = Math.round(w * scale);
  c.height = Math.round(h * scale);
  const g = c.getContext("2d", { willReadFrequently: true });
  if (!g) throw new Error("2D canvas unavailable");
  g.scale(scale, scale);
  return { c, g };
}

function rr(
  g: CanvasRenderingContext2D,
  x: number,
  y: number,
  w: number,
  h: number,
  r: number,
) {
  g.beginPath();
  g.roundRect(x, y, w, h, r);
  g.fill();
}

/** Shrinks the font until the text fits the width. */
function fitText(
  g: CanvasRenderingContext2D,
  text: string,
  weight: number,
  size: number,
  family: string,
  maxW: number,
) {
  let s = size;
  g.font = `${weight} ${s}px ${family}`;
  while (s > 12 && g.measureText(text).width > maxW) {
    s -= 2;
    g.font = `${weight} ${s}px ${family}`;
  }
  return s;
}

function barcode(g: CanvasRenderingContext2D, x: number, y: number, h: number) {
  const seed = [
    3, 1, 2, 1, 4, 1, 1, 3, 2, 1, 1, 4, 2, 1, 3, 1, 2, 2, 1, 4, 1, 3, 1, 1, 2,
    3, 1, 2,
  ];
  let bx = x;
  for (const s of seed) {
    g.fillRect(bx, y, s * 5, h);
    bx += s * 5 + 6;
  }
}

/** Draws the photo so it covers the rectangle (like object-fit: cover). */
function cover(
  g: CanvasRenderingContext2D,
  img: Photo,
  x: number,
  y: number,
  w: number,
  h: number,
  alignY = 0.5,
) {
  const s = Math.max(w / img.width, h / img.height);
  const dw = img.width * s;
  const dh = img.height * s;
  g.drawImage(img, x + (w - dw) / 2, y + (h - dh) * alignY, dw, dh);
}

/** The photo's background colour, averaged from a strip near its top. */
export function photoTone(img: Photo): string {
  const { g } = canvas(1, 1);
  g.drawImage(img, 0, 0, img.width, img.height * 0.12, 0, 0, 1, 1);
  const d = g.getImageData(0, 0, 1, 1).data;
  return `rgb(${d[0]}, ${d[1]}, ${d[2]})`;
}

let grain: HTMLCanvasElement | null = null;

/** Fine print-and-board noise, tiled: the bump map and an albedo overlay. */
export function grainArt() {
  if (grain) return grain;
  const size = 256;
  const { c, g } = canvas(size, size);
  const img = g.createImageData(size, size);
  let seed = 7;
  const rnd = () => {
    seed = (seed * 16807) % 2147483647;
    return seed / 2147483647;
  };
  for (let i = 0; i < size * size; i++) {
    // Fibres: mostly fine noise, now and then a longer streak.
    const v = 128 + (rnd() - 0.5) * 46 + (rnd() < 0.02 ? 30 : 0);
    img.data[i * 4] = v;
    img.data[i * 4 + 1] = v;
    img.data[i * 4 + 2] = v;
    img.data[i * 4 + 3] = 255;
  }
  g.putImageData(img, 0, 0);
  grain = c;
  return c;
}

/** Overlays the board's grain on printed art, very faintly. */
function printGrain(g: CanvasRenderingContext2D, w: number, h: number) {
  const pattern = g.createPattern(grainArt(), "repeat");
  if (!pattern) return;
  g.save();
  g.globalCompositeOperation = "overlay";
  g.globalAlpha = 0.16;
  g.fillStyle = pattern;
  g.fillRect(0, 0, w, h);
  g.restore();
}

/** A scalloped seal (a foil sticker), for the front-of-pack claim. */
function seal(
  g: CanvasRenderingContext2D,
  cx: number,
  cy: number,
  r: number,
  points = 22,
) {
  g.beginPath();
  for (let i = 0; i <= points * 2; i++) {
    const a = (i / (points * 2)) * Math.PI * 2 - Math.PI / 2;
    const rad = i % 2 === 0 ? r : r * 0.9;
    const x = cx + Math.cos(a) * rad;
    const y = cy + Math.sin(a) * rad;
    if (i === 0) g.moveTo(x, y);
    else g.lineTo(x, y);
  }
  g.closePath();
  g.fill();
}

// ---------------------------------------------------------------- box packs

export const BOX_W = 1024;
export const BOX_H = 1490;

/** Where the photographic front puts its claim seal (logical px). */
const SEAL = { x: 812, y: 610, r: 150 };

export type FrontArt = {
  /** The printed colours (sRGB). */
  art: HTMLCanvasElement;
  /**
   * The print finish, as linear data: red is the gloss laminate (clearcoat),
   * green the roughness, blue the metal (the foil seal). Lower resolution.
   */
  finish: HTMLCanvasElement;
  /** The board colour, for the carton's sides, top and bottom. */
  tone: string;
};

/** Pouch crimp seals, top and bottom (logical px of the front art). */
export const CRIMP = 104;

function crimps(g: CanvasRenderingContext2D, w: number, h: number) {
  for (const y0 of [0, h - CRIMP]) {
    g.fillStyle = "rgba(0,0,0,0.16)";
    g.fillRect(0, y0, w, CRIMP);
    for (let x = 0; x < w; x += 14) {
      g.fillStyle = "rgba(255,255,255,0.16)";
      g.fillRect(x, y0, 5, CRIMP);
      g.fillStyle = "rgba(0,0,0,0.18)";
      g.fillRect(x + 7, y0, 3, CRIMP);
    }
    g.fillStyle = "rgba(0,0,0,0.25)";
    g.fillRect(0, y0 === 0 ? CRIMP - 4 : y0, w, 4);
  }
}

/**
 * Front of a carton or a pouch: the food photograph, the name set large and
 * the claim on a foil seal. Without a photo, a flat print stands in.
 */
export function frontArt(
  product: DemoProduct,
  name: string,
  claim: string | null,
  f: Fonts,
  photo?: Photo,
  opts: { scale?: number; pouch?: boolean } = {},
): FrontArt {
  const a = ART[product];
  const scale = opts.scale ?? 1;
  const { c, g } = canvas(BOX_W, BOX_H, scale);
  const fin = canvas(BOX_W, BOX_H, 0.5);
  const tone = photo ? photoTone(photo) : a.base;

  // Finish: a satin laminate everywhere...
  fin.g.fillStyle = "rgb(110, 120, 0)";
  fin.g.fillRect(0, 0, BOX_W, BOX_H);

  if (photo) {
    cover(g, photo, 0, 0, BOX_W, BOX_H, 0.6);
    // Room for the name: the background darkens a little towards the top.
    const top = g.createLinearGradient(0, 0, 0, 620);
    top.addColorStop(0, "rgba(20,8,2,0.34)");
    top.addColorStop(1, "rgba(20,8,2,0)");
    g.fillStyle = top;
    g.fillRect(0, 0, BOX_W, 620);
    const foot = g.createLinearGradient(0, BOX_H - 260, 0, BOX_H);
    foot.addColorStop(0, "rgba(20,8,2,0)");
    foot.addColorStop(1, "rgba(20,8,2,0.38)");
    g.fillStyle = foot;
    g.fillRect(0, BOX_H - 260, BOX_W, 260);
    // ...and a glossier varnish over the food, faded in (no hard edge).
    const varnish = fin.g.createLinearGradient(0, 520, 0, 900);
    varnish.addColorStop(0, "rgb(110, 120, 0)");
    varnish.addColorStop(1, "rgb(170, 85, 0)");
    fin.g.fillStyle = varnish;
    fin.g.fillRect(0, 520, BOX_W, 380);
    fin.g.fillStyle = "rgb(170, 85, 0)";
    fin.g.fillRect(0, 900, BOX_W, BOX_H - 900);
  } else {
    g.fillStyle = a.base;
    g.fillRect(0, 0, BOX_W, BOX_H);
    g.fillStyle = a.band;
    g.beginPath();
    g.moveTo(0, 980);
    g.lineTo(BOX_W, 760);
    g.lineTo(BOX_W, BOX_H);
    g.lineTo(0, BOX_H);
    g.fill();
    g.fillStyle = a.accent;
    for (let r = 0; r < 2; r++)
      for (let k = 0; k < 3; k++)
        rr(g, 80 + k * 170, 1060 + r * 170, 140, 140, 70);
  }

  // The name: the last word large, the rest above it.
  const words = name.toUpperCase().split(" ");
  const last = words.pop() ?? "";
  const lead = words.join(" ");
  const top = opts.pouch ? CRIMP + 40 : 0;
  g.textAlign = "center";
  g.lineJoin = "round";
  const ink = (text: string, size: number, y: number) => {
    g.save();
    g.shadowColor = "rgba(0,0,0,0.35)";
    g.shadowBlur = 24;
    g.shadowOffsetY = 8;
    g.strokeStyle = a.stroke;
    g.lineWidth = Math.max(6, size * 0.075);
    g.strokeText(text, BOX_W / 2, y);
    g.restore();
    g.fillStyle = a.ink;
    g.fillText(text, BOX_W / 2, y);
    fin.g.fillStyle = "rgb(120, 95, 0)";
    fin.g.font = g.font;
    fin.g.textAlign = "center";
    fin.g.fillText(text, BOX_W / 2, y);
  };
  let y = top + 190;
  if (lead) {
    const s = fitText(g, lead, 800, 124, f.display, BOX_W - 200);
    ink(lead, s, y);
    y += s * 0.2;
  }
  const s = fitText(g, last, 800, lead ? 236 : 260, f.display, BOX_W - 140);
  y += s * 0.92;
  ink(last, s, y);
  // A fine foil rule under the name.
  g.fillStyle = a.accent;
  g.fillRect(BOX_W / 2 - 150, y + 44, 300, 5);
  fin.g.fillStyle = "rgb(200, 60, 150)";
  fin.g.fillRect(BOX_W / 2 - 150, y + 44, 300, 5);

  if (claim) {
    const { x: cx, y: cy, r } = SEAL;
    g.save();
    g.shadowColor = "rgba(0,0,0,0.35)";
    g.shadowBlur = 26;
    g.shadowOffsetY = 10;
    const foil = g.createRadialGradient(
      cx - r * 0.35,
      cy - r * 0.4,
      r * 0.1,
      cx,
      cy,
      r,
    );
    foil.addColorStop(0, "#fbe7a6");
    foil.addColorStop(0.55, "#e0ad48");
    foil.addColorStop(1, "#a8731f");
    g.fillStyle = foil;
    seal(g, cx, cy, r);
    g.restore();
    g.strokeStyle = "rgba(90,52,10,0.55)";
    g.lineWidth = 4;
    g.beginPath();
    g.arc(cx, cy, r * 0.78, 0, Math.PI * 2);
    g.stroke();
    g.fillStyle = "#3a2108";
    const parts = claim.toUpperCase().split(" ");
    parts.forEach((p, i) => {
      fitText(g, p, 800, 70, f.display, r * 1.3);
      g.fillText(p, cx, cy + (i - (parts.length - 1) / 2) * 70 + 25);
    });
    // Foil: metallic, fairly smooth.
    fin.g.fillStyle = "rgb(110, 80, 130)";
    seal(fin.g, cx, cy, r);
  }
  g.textAlign = "left";

  if (opts.pouch) crimps(g, BOX_W, BOX_H);
  printGrain(g, BOX_W, BOX_H);
  return { art: c, finish: fin.c, tone };
}

/** A plain back for the demo packs (never read up close). */
export function plainBack(product: DemoProduct, tone?: string, pouch = false) {
  const a = ART[product];
  const { c, g } = canvas(512, 745);
  g.fillStyle = tone ?? a.base;
  g.fillRect(0, 0, 512, 745);
  g.fillStyle = PAPER;
  rr(g, 40, 80, 432, 500, 18);
  g.fillStyle = a.band;
  for (let i = 0; i < 9; i++)
    g.fillRect(70, 120 + i * 48, 372 - (i % 3) * 60, 12);
  g.fillStyle = PAPER;
  rr(g, 132, 600, 248, 96, 8);
  g.fillStyle = INK;
  g.save();
  g.scale(0.5, 0.5);
  barcode(g, 288, 1220, 150);
  g.restore();
  if (pouch) {
    g.save();
    g.scale(0.5, 0.5);
    crimps(g, BOX_W, BOX_H);
    g.restore();
  }
  printGrain(g, 512, 745);
  return c;
}

/**
 * A carton's narrow side (as seen from outside, top up): the board colour,
 * a soft fall-off of the light, and the name reading upwards.
 */
export function sideArt(
  product: DemoProduct,
  name: string,
  f: Fonts,
  tone: string,
  ratio: number,
) {
  const a = ART[product];
  const h = BOX_H;
  const w = Math.max(64, Math.round(h * ratio));
  const { c, g } = canvas(w, h);
  g.fillStyle = tone;
  g.fillRect(0, 0, w, h);
  const shade = g.createLinearGradient(0, 0, 0, h);
  shade.addColorStop(0, "rgba(0,0,0,0.18)");
  shade.addColorStop(0.5, "rgba(0,0,0,0)");
  shade.addColorStop(1, "rgba(0,0,0,0.22)");
  g.fillStyle = shade;
  g.fillRect(0, 0, w, h);
  g.save();
  g.translate(w / 2, h / 2);
  g.rotate(-Math.PI / 2);
  g.textAlign = "center";
  g.textBaseline = "middle";
  const text = name.toUpperCase();
  fitText(g, text, 800, w * 0.5, f.display, h * 0.8);
  g.fillStyle = a.ink;
  g.fillText(text, 0, 0);
  g.restore();
  // The glue flap's edge, near the back.
  g.fillStyle = "rgba(0,0,0,0.12)";
  g.fillRect(w - 10, 0, 2, h);
  printGrain(g, w, h);
  return c;
}

/** A carton's top or bottom: the board colour and the tuck flap's crease. */
export function endArt(tone: string, ratio: number) {
  const w = 512;
  const h = Math.max(32, Math.round(w * ratio));
  const { c, g } = canvas(w, h);
  g.fillStyle = tone;
  g.fillRect(0, 0, w, h);
  g.fillStyle = "rgba(0,0,0,0.16)";
  g.fillRect(0, 0, w, h);
  g.fillStyle = "rgba(0,0,0,0.22)";
  g.fillRect(0, Math.round(h * 0.22), w, 2);
  g.fillStyle = "rgba(255,255,255,0.12)";
  g.fillRect(0, Math.round(h * 0.22) + 2, w, 1);
  printGrain(g, w, h);
  return c;
}

export type MarkRect = { x: number; y: number; w: number; h: number };
export type Mark = { key: FoundKey; rects: MarkRect[] };

/**
 * The back of the hero pack: the fixture's per-100 g rows and ingredients on
 * a white panel, on the carton's board colour. Returns where each
 * highlighted ingredient was printed (logical px), for the highlight, the
 * scan and the particles.
 */
export function backLabel(
  label: HeroLabel,
  f: Fonts,
  opts: { scale?: number; tone?: string } = {},
) {
  const scale = opts.scale ?? 1;
  const { c, g } = canvas(BOX_W, BOX_H, scale);
  g.fillStyle = opts.tone ?? ART.sf_biscuit.base;
  g.fillRect(0, 0, BOX_W, BOX_H);
  g.fillStyle = INK;
  g.textBaseline = "alphabetic";
  const L = 70;
  const R = BOX_W - 70;
  // Measure first, then draw the panel under the text.
  const draw = (paint: boolean) => {
    const marks = new Map<FoundKey, MarkRect[]>();
    fitText(g, label.nutritionTitle, 800, 60, f.display, R - L);
    if (paint) g.fillText(label.nutritionTitle, L, 132);
    if (paint) g.fillRect(L, 160, R - L, 10);
    let y = 236;
    for (const row of label.rows) {
      const s = fitText(g, row.label, 500, 40, f.body, R - L - 180);
      g.font = `500 ${s}px ${f.body}`;
      if (paint) g.fillText(row.label, L, y);
      g.font = `700 40px ${f.body}`;
      g.textAlign = "right";
      if (paint) g.fillText(row.value, R, y);
      g.textAlign = "left";
      if (paint) g.fillRect(L, y + 18, R - L, 2);
      y += 66;
    }
    y += 70;
    fitText(g, label.ingredientsTitle, 800, 52, f.display, R - L);
    if (paint) g.fillText(label.ingredientsTitle, L, y);
    y += 72;
    // Ingredients, wrapped word by word; marks are recorded per word box.
    g.font = `500 44px ${f.body}`;
    const space = g.measureText(" ").width;
    let x = L;
    label.ingredients.forEach((ing, i) => {
      const text = ing.text + (i < label.ingredients.length - 1 ? "," : ".");
      for (const w of text.split(" ")) {
        const wd = g.measureText(w).width;
        if (x + wd > R) {
          x = L;
          y += 64;
        }
        if (paint) g.fillText(w, x, y);
        if (ing.mark) {
          const clean = w.replace(/[,.]$/, "");
          const cw = g.measureText(clean).width;
          const list = marks.get(ing.mark) ?? [];
          marks.set(ing.mark, list);
          // Join with the previous box on the same line (multi-word phrases).
          const last = list[list.length - 1];
          if (last && Math.abs(last.y - (y - 42)) < 2) {
            last.w = x + cw - last.x;
          } else list.push({ x: x - 4, y: y - 42, w: cw + 8, h: 56 });
        }
        x += wd + space;
      }
    });
    return { marks, bottom: y + 30 };
  };
  const { bottom } = draw(false);
  g.fillStyle = PAPER;
  rr(g, 36, 36, BOX_W - 72, bottom + 24 - 36, 22);
  g.fillStyle = INK;
  const { marks, bottom: labelBottom } = draw(true);
  // The barcode, on its own white patch.
  g.fillStyle = PAPER;
  rr(g, 262, BOX_H - 270, 500, 210, 12);
  g.fillStyle = INK;
  barcode(g, 288, BOX_H - 245, 150);
  return {
    canvas: c,
    scale,
    marks: [...marks].map(([key, rects]) => ({ key, rects })),
    labelTop: 60,
    labelBottom,
  };
}

/**
 * Ink pixels inside the given rects (logical px), sampled every `step`
 * logical px, for a canvas stored at `scale` times its logical size.
 */
export function inkPoints(
  c: HTMLCanvasElement,
  rects: MarkRect[],
  step = 3,
  scale = 1,
) {
  const g = c.getContext("2d", { willReadFrequently: true });
  const pts: { x: number; y: number }[] = [];
  if (!g) return pts;
  const st = Math.max(1, Math.round(step * scale));
  for (const r of rects) {
    const x0 = Math.max(0, Math.floor(r.x * scale));
    const y0 = Math.max(0, Math.floor(r.y * scale));
    const w = Math.min(c.width - x0, Math.ceil(r.w * scale));
    const h = Math.min(c.height - y0, Math.ceil(r.h * scale));
    if (w <= 0 || h <= 0) continue;
    const d = g.getImageData(x0, y0, w, h).data;
    for (let yy = 0; yy < h; yy += st)
      for (let xx = 0; xx < w; xx += st) {
        const i = (yy * w + xx) * 4;
        // Dark ink on paper.
        if ((d[i] ?? 255) < 120)
          pts.push({ x: (x0 + xx) / scale, y: (y0 + yy) / scale });
      }
  }
  return pts;
}

// ---------------------------------------------------------------- round packs

/**
 * A wrap-around label for a can or a tub (u = 0.5 faces the camera).
 * `aspect` is the label's real width over its height (circumference / h):
 * the art is drawn squeezed by that so it isn't stretched on the pack.
 */
export function wrapArt(
  product: DemoProduct,
  name: string,
  f: Fonts,
  photo?: Photo,
  aspect = 2,
) {
  const a = ART[product];
  const W = 2048;
  const H = 1024;
  const { c, g } = canvas(W, H);
  const tone = product === "curd" && photo ? photoTone(photo) : a.base;
  g.fillStyle = tone;
  g.fillRect(0, 0, W, H);
  g.fillStyle = a.band;
  if (product === "cola") {
    g.beginPath();
    g.moveTo(0, 620);
    for (let x = 0; x <= W; x += 32) g.lineTo(x, 620 + Math.sin(x / 160) * 60);
    g.lineTo(W, H);
    g.lineTo(0, H);
    g.fill();
  } else {
    g.fillRect(0, 0, W, 150);
    g.fillRect(0, H - 130, W, 130);
  }
  // Horizontal squeeze: canvas px per unit across vs. down the label.
  const k = W / H / aspect;
  if (photo && product === "curd") {
    // The bowl, beside the name (u = 0.5 is the front).
    const h = H - 150 - 130;
    const w = Math.round(h * (photo.width / photo.height) * k);
    // Its left and right edges fade into the label's colour.
    const tmp = canvas(w, h);
    cover(tmp.g, photo, 0, 0, w, h);
    const fade = tmp.g.createLinearGradient(0, 0, w, 0);
    fade.addColorStop(0, "rgba(0,0,0,0)");
    fade.addColorStop(0.22, "rgba(0,0,0,1)");
    fade.addColorStop(0.8, "rgba(0,0,0,1)");
    fade.addColorStop(1, "rgba(0,0,0,0)");
    tmp.g.globalCompositeOperation = "destination-in";
    tmp.g.fillStyle = fade;
    tmp.g.fillRect(0, 0, w, h);
    g.drawImage(tmp.c, W / 2 - w * 0.12, 150);
  }
  g.save();
  g.translate(W / 2, 0);
  g.scale(k, 1);
  g.fillStyle = product === "cola" ? a.ink : a.band;
  const text = name.toUpperCase();
  if (photo && product === "curd") {
    g.textAlign = "right";
    const s = fitText(g, text, 800, 210, f.display, 520 / k);
    g.fillText(text, -0.12 * (W / 2), 520 + s * 0.35);
  } else {
    g.textAlign = "center";
    const s = fitText(g, text, 800, 330, f.display, 900 / k);
    g.fillText(text, 0, 500 + s * 0.35);
  }
  g.restore();
  g.textAlign = "left";
  printGrain(g, W, H);
  return c;
}

/** A soft glow for the scan beam. */
export function glowArt() {
  const { c, g } = canvas(256, 64);
  const grad = g.createLinearGradient(0, 0, 0, 64);
  grad.addColorStop(0, "rgba(242,193,78,0)");
  grad.addColorStop(0.5, "rgba(242,193,78,1)");
  grad.addColorStop(1, "rgba(242,193,78,0)");
  g.fillStyle = grad;
  g.fillRect(0, 0, 256, 64);
  return c;
}

/** A soft elliptical contact shadow (alpha only). */
export function shadowArt() {
  const { c, g } = canvas(256, 256);
  const grad = g.createRadialGradient(128, 128, 0, 128, 128, 128);
  grad.addColorStop(0, "rgba(0,0,0,0.62)");
  grad.addColorStop(0.35, "rgba(0,0,0,0.38)");
  grad.addColorStop(0.7, "rgba(0,0,0,0.1)");
  grad.addColorStop(1, "rgba(0,0,0,0)");
  g.fillStyle = grad;
  g.fillRect(0, 0, 256, 256);
  return c;
}
