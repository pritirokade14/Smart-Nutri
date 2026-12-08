import en from "@smartnutri/i18n/messages/en.json";
import { createTranslator } from "next-intl";
import { afterAll, beforeAll, describe, expect, it, vi } from "vitest";
import type { Translator } from "@/features/analysis/lib/reasons";
import { heroLabel } from "@/features/landing/data/content";
import { backLabel } from "@/features/landing/motion/textures";

// jsdom has no 2D canvas: a fake context that measures 20 px per character.
beforeAll(() => {
  const fake = new Proxy(
    { measureText: (s: string) => ({ width: s.length * 20 }) },
    {
      get: (target, key) =>
        key in target ? target[key as keyof typeof target] : () => {},
      set: () => true,
    },
  );
  vi.spyOn(HTMLCanvasElement.prototype, "getContext").mockReturnValue(
    fake as unknown as CanvasRenderingContext2D,
  );
});
afterAll(() => vi.restoreAllMocks());

const t = createTranslator({
  locale: "en",
  messages: en,
}) as unknown as Translator;

describe("hero back label", () => {
  it("records where maltodextrin, palm oil and salt are printed", () => {
    const back = backLabel(heroLabel(t), { display: "x", body: "x" });
    expect(back.marks.map((m) => m.key)).toEqual([
      "maltodextrin",
      "palm",
      "salt",
    ]);
    for (const m of back.marks) {
      expect(m.rects.length).toBeGreaterThan(0);
      for (const r of m.rects) {
        expect(r.w).toBeGreaterThan(0);
        expect(r.y).toBeGreaterThan(back.labelTop);
        expect(r.y).toBeLessThan(back.labelBottom);
      }
    }
  });

  it("keeps the marks in logical px when drawn at a higher resolution", () => {
    const fonts = { display: "x", body: "x" };
    const plain = backLabel(heroLabel(t), fonts);
    const sharp = backLabel(heroLabel(t), fonts, { scale: 1.5 });
    expect(sharp.scale).toBe(1.5);
    expect(sharp.marks).toEqual(plain.marks);
    expect(sharp.labelBottom).toBe(plain.labelBottom);
  });
});
