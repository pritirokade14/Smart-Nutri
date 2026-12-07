import type { FoundKey, HeroLabel } from "../data/content";
import type { DemoProduct } from "../data/fixtures";

// Pack artwork drawn on 2D canvases for the 3D stage. The words printed on a
// pack (name, claim, nutrition rows, ingredients) come from the fixture
// product and the i18n catalogue via props; nothing here is UI copy. The
// colours are print colours of the illustrated packs, not UI colours.

export const PAPER = "#fbf7ef";
export const INK = "#1d1d1b";

const ART: Record<
  DemoProduct,
  { base: string; band: string; ink: string; accent: string }
> = {
  sf_biscuit: {
    base: "#e8d6b0",
    band: "#6b3a1e",
    ink: "#3b2312",
    accent: "#d9a441",
  },
  namkeen: {
    base: "#c8452b",
    band: "#f2c14e",
    ink: "#fff6e6",
    accent: "#2b1a12",
  },
  cola: { base: "#2a1512", band: "#c2272d", ink: "#fbeee2", accent: "#f2c14e" },
  curd: { base: "#f7f6f1", band: "#2f5fa8", ink: "#16305e", accent: "#9cc3e8" },
};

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

function canvas(w: number, h: number) {
  const c = document.createElement("canvas");
  c.width = w;
  c.height = h;
  const g = c.getContext("2d", { willReadFrequently: true });
  if (!g) throw new Error("2D canvas unavailable");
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

// ---------------------------------------------------------------- box packs

export const BOX_W = 1024;
export const BOX_H = 1490;

/** Front of a box or pouch: name, claim badge, a window of the food. */
export function frontArt(
  product: DemoProduct,
  name: string,
  claim: string | null,
  f: Fonts,
) {
  const a = ART[product];
  const { c, g } = canvas(BOX_W, BOX_H);
  g.fillStyle = a.base;
  g.fillRect(0, 0, BOX_W, BOX_H);
  // A diagonal band.
  g.fillStyle = a.band;
  g.beginPath();
  g.moveTo(0, 980);
  g.lineTo(BOX_W, 760);
  g.lineTo(BOX_W, BOX_H);
  g.lineTo(0, BOX_H);
  g.fill();
  // Name, set large.
  g.fillStyle = a.ink;
  const words = name.toUpperCase().split(" ");
  let y = 250;
  for (const w of words) {
    const s = fitText(g, w, 800, 190, f.display, BOX_W - 160);
    g.fillText(w, 80, y);
    y += s * 0.95;
  }
  // The food, as rounded tiles.
  g.fillStyle = a.accent;
  for (let r = 0; r < 2; r++)
    for (let k = 0; k < 3; k++)
      rr(g, 80 + k * 170, 1060 + r * 170, 140, 140, 70);
  if (claim) {
    g.fillStyle = "#f2c14e";
    g.beginPath();
    g.arc(760, 860, 185, 0, Math.PI * 2);
    g.fill();
    g.fillStyle = INK;
    g.textAlign = "center";
    const parts = claim.toUpperCase().split(" ");
    parts.forEach((p, i) => {
      fitText(g, p, 800, 84, f.display, 300);
      g.fillText(p, 760, 850 + (i - (parts.length - 1) / 2) * 84 + 28);
    });
    g.textAlign = "left";
  }
  return c;
}

/** A plain back for the demo packs (never read up close). */
export function plainBack(product: DemoProduct) {
  const a = ART[product];
  const { c, g } = canvas(512, 745);
  g.fillStyle = a.base;
  g.fillRect(0, 0, 512, 745);
  g.fillStyle = PAPER;
  rr(g, 40, 60, 432, 520, 18);
  g.fillStyle = a.band;
  for (let i = 0; i < 9; i++)
    g.fillRect(70, 100 + i * 50, 372 - (i % 3) * 60, 14);
  g.fillStyle = INK;
  g.save();
  g.scale(0.5, 0.5);
  barcode(g, 220, 1230, 180);
  g.restore();
  return c;
}

export type MarkRect = { x: number; y: number; w: number; h: number };
export type Mark = { key: FoundKey; rects: MarkRect[] };

/**
 * The back of the hero pack: the fixture's per-100 g rows and ingredients.
 * Returns where each highlighted ingredient was printed, for the highlight,
 * the scan and the particles.
 */
export function backLabel(label: HeroLabel, f: Fonts) {
  const { c, g } = canvas(BOX_W, BOX_H);
  g.fillStyle = PAPER;
  g.fillRect(0, 0, BOX_W, BOX_H);
  g.fillStyle = INK;
  g.textBaseline = "alphabetic";
  const L = 70;
  const R = BOX_W - 70;
  fitText(g, label.nutritionTitle, 800, 60, f.display, R - L);
  g.fillText(label.nutritionTitle, L, 132);
  g.fillRect(L, 160, R - L, 10);
  let y = 236;
  for (const row of label.rows) {
    const s = fitText(g, row.label, 500, 40, f.body, R - L - 180);
    g.font = `500 ${s}px ${f.body}`;
    g.fillText(row.label, L, y);
    g.font = `700 40px ${f.body}`;
    g.textAlign = "right";
    g.fillText(row.value, R, y);
    g.textAlign = "left";
    g.fillRect(L, y + 18, R - L, 2);
    y += 66;
  }
  y += 70;
  fitText(g, label.ingredientsTitle, 800, 52, f.display, R - L);
  g.fillText(label.ingredientsTitle, L, y);
  y += 72;
  // Ingredients, wrapped word by word; marks are recorded per word box.
  g.font = `500 44px ${f.body}`;
  const space = g.measureText(" ").width;
  let x = L;
  const marks = new Map<FoundKey, MarkRect[]>();
  label.ingredients.forEach((ing, i) => {
    const text = ing.text + (i < label.ingredients.length - 1 ? "," : ".");
    for (const w of text.split(" ")) {
      const wd = g.measureText(w).width;
      if (x + wd > R) {
        x = L;
        y += 64;
      }
      g.fillText(w, x, y);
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
  const labelBottom = y + 30;
  barcode(g, 330, BOX_H - 230, 150);
  return {
    canvas: c,
    marks: [...marks].map(([key, rects]) => ({ key, rects })),
    labelTop: 60,
    labelBottom,
  };
}

/** Ink pixels inside the given rects, sampled every `step` px. */
export function inkPoints(c: HTMLCanvasElement, rects: MarkRect[], step = 3) {
  const g = c.getContext("2d", { willReadFrequently: true });
  const pts: { x: number; y: number }[] = [];
  if (!g) return pts;
  for (const r of rects) {
    const x0 = Math.max(0, Math.floor(r.x));
    const y0 = Math.max(0, Math.floor(r.y));
    const w = Math.min(c.width - x0, Math.ceil(r.w));
    const h = Math.min(c.height - y0, Math.ceil(r.h));
    if (w <= 0 || h <= 0) continue;
    const d = g.getImageData(x0, y0, w, h).data;
    for (let yy = 0; yy < h; yy += step)
      for (let xx = 0; xx < w; xx += step) {
        const i = (yy * w + xx) * 4;
        // Dark ink on paper.
        if ((d[i] ?? 255) < 120) pts.push({ x: x0 + xx, y: y0 + yy });
      }
  }
  return pts;
}

// ---------------------------------------------------------------- round packs

/** A wrap-around label for a can or a tub (u = 0.5 faces the camera). */
export function wrapArt(product: DemoProduct, name: string, f: Fonts) {
  const a = ART[product];
  const { c, g } = canvas(2048, 1024);
  g.fillStyle = a.base;
  g.fillRect(0, 0, 2048, 1024);
  g.fillStyle = a.band;
  if (product === "cola") {
    g.beginPath();
    g.moveTo(0, 620);
    for (let x = 0; x <= 2048; x += 32)
      g.lineTo(x, 620 + Math.sin(x / 160) * 60);
    g.lineTo(2048, 1024);
    g.lineTo(0, 1024);
    g.fill();
  } else {
    g.fillRect(0, 0, 2048, 170);
    g.fillRect(0, 860, 2048, 164);
  }
  g.fillStyle = product === "cola" ? a.ink : a.band;
  g.textAlign = "center";
  const s = fitText(g, name.toUpperCase(), 800, 330, f.display, 900);
  g.fillText(name.toUpperCase(), 1024, 500 + s * 0.35);
  g.textAlign = "left";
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
