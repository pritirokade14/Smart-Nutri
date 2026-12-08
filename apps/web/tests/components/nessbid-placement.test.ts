import { readdirSync, readFileSync, statSync } from "node:fs";
import { join, relative } from "node:path";
import en from "@smartnutri/i18n/messages/en.json";
import hi from "@smartnutri/i18n/messages/hi.json";
import mr from "@smartnutri/i18n/messages/mr.json";
import { describe, expect, it } from "vitest";

// NessBid (Shree Babaji Foods) lets us show its real packs on the landing
// page, as photos only. They must never sit beside a verdict, a status, a
// score, a claim check or any judgement, and the copy must never suggest
// SmartNutri rated, tested, endorses or criticises the brand. The packs
// live only in the kitchen section (components/Kitchen.tsx).

const SRC = join(process.cwd(), "src");
const code = (p: string) =>
  readFileSync(p, "utf8")
    // Comments may explain the rule and name the brand.
    .replace(/\/\*[\s\S]*?\*\//g, "")
    .replace(/\{\/\*[\s\S]*?\*\/\}/g, "")
    .replace(/^\s*\/\/.*$/gm, "");

const walk = (dir: string): string[] =>
  readdirSync(dir).flatMap((n) => {
    const p = join(dir, n);
    return statSync(p).isDirectory()
      ? walk(p)
      : /\.(tsx?|css)$/.test(n)
        ? [p]
        : [];
  });

// The brand's images, its alt keys and the kitchen section's keys.
const BRAND = /nessbid|landing\.kitchen|useTranslations\("landing\.kitchen"\)/i;
const KITCHEN = "features/landing/components/Kitchen.tsx";
const PAGE = "app/[locale]/(public)/page.tsx";

describe("NessBid packs appear only in the kitchen section", () => {
  it("the pattern catches the image path and the i18n keys", () => {
    expect("/landing/nessbid/cumin.webp").toMatch(BRAND);
    expect('useTranslations("landing.kitchen")').toMatch(BRAND);
    expect('t("landing.kitchen.credit")').toMatch(BRAND);
  });

  for (const f of [
    "features/landing/components/Demo.tsx",
    "features/landing/components/Hero.tsx",
    "features/landing/components/StatusPill.tsx",
    // Claims and Trust live here.
    "features/landing/components/Sections.tsx",
    "features/landing/components/Goals.tsx",
    "features/landing/motion/Stage.tsx",
    "features/landing/motion/textures.ts",
    "features/landing/data/content.ts",
    "features/landing/data/fixtures.ts",
  ]) {
    it(`not in ${f}`, () => {
      expect(code(join(SRC, f))).not.toMatch(BRAND);
    });
  }

  it("nowhere in src except the kitchen section", () => {
    const hits = walk(SRC)
      .filter((p) => BRAND.test(code(p)))
      .map((p) => relative(SRC, p));
    expect(hits).toEqual([KITCHEN]);
  });

  it("the page renders the kitchen section on its own, between the goals and the portal", () => {
    const page = code(join(SRC, PAGE));
    // Whitespace aside, nothing else sits between the goals and the portal.
    expect(page).toMatch(/<Goals \/>\s*<Kitchen \/>\s*<Portal \/>/);
    expect(page.match(/<Kitchen \/>/g)).toHaveLength(1);
  });
});

describe("the kitchen section holds no judgement", () => {
  const src = code(join(SRC, KITCHEN));

  it("no verdict, status, score or claim parts", () => {
    expect(src).not.toMatch(
      /StatusPill|VerdictBadge|NutriScore|ReasonList|data-verdict|verdict|status\.|claim|score|fixture|lp-acc|lp-soft-acc/i,
    );
  });

  it("imports only the photo helpers", () => {
    const imports = [...src.matchAll(/from\s+"([^"]+)"/g)].map((m) => m[1]);
    expect(imports.sort()).toEqual([
      "./LandingImage",
      "next-intl",
      "next/image",
    ]);
  });

  // Words that would judge, rate or endorse a product, in all three
  // languages, plus the status labels the app uses.
  const JUDGE =
    /verdict|caution|avoid|unknown|unclear|\bok\b|safe|unsafe|healthy|unhealthy|rated|rating|tested|approved|endorse|recommend|certified|score|sugar|salt|fat|warning|सुरक्षित|सावधान|बचें|अज्ञात|स्वस्थ|रेटिंग|परीक्षण|सिफ़ारिश|सुरक्षित|टाळा|सावधगिरी|अज्ञात|शिफारस|चाचणी/i;
  const statusWords = (m: typeof en) => Object.values(m.status);

  for (const [locale, m] of [
    ["en", en],
    ["hi", hi],
    ["mr", mr],
  ] as const) {
    it(`${locale} kitchen copy is neutral and credits the brand`, () => {
      const k = m.landing.kitchen;
      const text = JSON.stringify(k);
      expect(text).not.toMatch(JUDGE);
      for (const s of statusWords(m)) expect(text).not.toContain(s);
      expect(k.credit).toContain("NessBid");
      expect(k.credit).toContain("Shree Babaji Foods");
      for (const alt of Object.values(k.pack_alt))
        expect(alt).toContain("NessBid");
    });

    it(`${locale}: the brand is named only under landing.kitchen`, () => {
      const hits: string[] = [];
      const visit = (node: unknown, path: string) => {
        if (typeof node === "string") {
          if (/nessbid|babaji/i.test(node)) hits.push(path);
        } else if (node && typeof node === "object") {
          for (const [k, v] of Object.entries(node))
            visit(v, path ? `${path}.${k}` : k);
        }
      };
      visit(m, "");
      expect(hits.length).toBeGreaterThan(0);
      expect(hits.filter((p) => !p.startsWith("landing.kitchen."))).toEqual([]);
    });
  }
});
