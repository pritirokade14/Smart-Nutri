import { readdirSync, readFileSync, statSync } from "node:fs";
import { join } from "node:path";
import { describe, expect, it } from "vitest";

// The Forest brand is green, so on or beside a verdict it could read as "ok".
// The verdict components use neutral tokens only; this keeps it that way.

const SRC = join(process.cwd(), "src");
const read = (p: string) =>
  readFileSync(join(SRC, p), "utf8")
    // Comments may explain the rule and name the brand.
    .replace(/\/\*[\s\S]*?\*\//g, "")
    .replace(/\{\/\*[\s\S]*?\*\/\}/g, "")
    .replace(/^\s*\/\/.*$/gm, "");

const VERDICT_FILES = [
  "features/analysis/components/VerdictCard.tsx",
  "features/analysis/components/SuitsStrip.tsx",
  "features/analysis/components/ExplanationCard.tsx",
  "features/product/components/CompareTable.tsx",
  "features/product/components/CompareView.tsx",
  "features/meals/components/LogMealButton.tsx",
];

// Tailwind utilities or CSS variables built from the brand tokens.
const BRAND =
  /(?:^|[\s"'`:(-])(?:[a-z]+-)?brand-(?:primary|strong|soft|on)\b|--color-brand/;
// Buttons whose default (primary) or secondary variant is brand-filled.
const BRAND_BUTTON =
  /variant(?:=|:\s*)["'](?:primary|secondary)["']|<Button(?![^>]*variant)[^>]*>|buttonClass\(\s*\)|buttonClass\(\{(?![^}]*variant)[^}]*\}\)/;

describe("verdict components never use the brand colour", () => {
  it("the patterns catch brand classes and brand buttons", () => {
    for (const s of [
      'className="bg-brand-soft"',
      "focus-visible:outline-brand-primary",
      "var(--color-brand-primary)",
    ])
      expect(s).toMatch(BRAND);
    for (const s of [
      '<Button variant="secondary">',
      "<Button onClick={go}>",
      "buttonClass()",
      'buttonClass({ size: "sm" })',
    ])
      expect(s).toMatch(BRAND_BUTTON);
    expect('<Button variant="outline">').not.toMatch(BRAND_BUTTON);
  });

  for (const f of VERDICT_FILES) {
    it(f, () => {
      const s = read(f);
      expect(s).not.toMatch(BRAND);
      expect(s).not.toMatch(BRAND_BUTTON);
    });
  }
});

const walk = (dir: string): string[] =>
  readdirSync(dir).flatMap((n) => {
    const p = join(dir, n);
    return statSync(p).isDirectory() ? walk(p) : /\.tsx?$/.test(n) ? [p] : [];
  });

describe("accent tokens are decorative only", () => {
  for (const feature of ["analysis", "product", "members"]) {
    it(`not used in features/${feature}`, () => {
      for (const p of walk(join(SRC, "features", feature)))
        expect(readFileSync(p, "utf8"), p).not.toMatch(
          /accent-(?:warm|peach)|--color-accent/,
        );
    });
  }
});
