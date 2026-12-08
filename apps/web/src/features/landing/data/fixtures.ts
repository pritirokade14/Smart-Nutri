import type { components } from "@smartnutri/api-client";
import { type ClaimCheck, readClaims } from "@/features/analysis/lib/report";
import cola from "../../../../../../packages/test-fixtures/responses/analyze/cola.json";
import curd from "../../../../../../packages/test-fixtures/responses/analyze/curd.json";
import namkeen from "../../../../../../packages/test-fixtures/responses/analyze/namkeen.json";
import oats from "../../../../../../packages/test-fixtures/responses/analyze/oats.json";
import sfBiscuit from "../../../../../../packages/test-fixtures/responses/analyze/sf_biscuit.json";
import wheyPowder from "../../../../../../packages/test-fixtures/responses/analyze/whey_powder.json";
import index from "../../../../../../packages/test-fixtures/responses/index.json";

// The landing page's examples come straight from the shared test fixtures:
// the golden POST /v1/analyze bodies the rules engine generated
// (packages/test-fixtures/responses/analyze, which the API tests keep equal
// to expected/<product>.<member>.json). They are imported at build time and
// only picked apart here. Nothing in this module decides, changes or
// reorders a verdict; tests/features/landing/demo-data.test.ts proves the
// result equals expected/*.
//
// Server-side only: import it from Server Components, never from a client
// module (it would ship every member of every golden response).

type AnalyzeOut = components["schemas"]["AnalyzeOut"];
export type ReasonOut = components["schemas"]["ReasonOut"];

const RESPONSES = {
  sf_biscuit: sfBiscuit,
  namkeen,
  cola,
  curd,
  oats,
  whey_powder: wheyPowder,
} as unknown as Record<FixtureProduct, AnalyzeOut>;

export type FixtureProduct =
  | "sf_biscuit"
  | "namkeen"
  | "cola"
  | "curd"
  | "oats"
  | "whey_powder";

/** "Try it yourself": the products, in the order the demo spins through. */
export const DEMO_PRODUCTS = ["sf_biscuit", "namkeen", "cola", "curd"] as const;
export type DemoProduct = (typeof DEMO_PRODUCTS)[number];

/** "Try it yourself": the example people, in chip order. */
export const DEMO_MEMBERS = [
  "diabetic_adult",
  "bp_parent",
  "peanut_allergic",
  "alert_child",
  "weight_loss_adult",
  "vegan_adult",
] as const;
export type DemoMember = (typeof DEMO_MEMBERS)[number];

/** The hero's answer card: one pack (sf_biscuit), three goals. */
export const HERO_PRODUCT = "sf_biscuit" as const;
export const HERO_MEMBERS = [
  "diabetic_adult",
  "bp_parent",
  "build_muscle_adult",
] as const;
export type HeroMember = (typeof HERO_MEMBERS)[number];

/** The claims section: the fixture products that carry a front-of-pack claim. */
export const CLAIM_PRODUCTS = ["sf_biscuit", "oats", "whey_powder"] as const;
export type ClaimProduct = (typeof CLAIM_PRODUCTS)[number];

export type FixtureVerdict = {
  /** Exactly the engine's status string. */
  status: string;
  /** Exactly the engine's reasons, in engine order, with their params. */
  reasons: ReasonOut[];
};

const MEMBER_IDS = index.members as Record<string, string>;

/** One member's verdict for one fixture product, exactly as the engine gave it. */
export function fixtureVerdict(
  product: FixtureProduct,
  member: string,
): FixtureVerdict {
  const id = MEMBER_IDS[member];
  const verdict = RESPONSES[product].verdicts.find((v) => v.member_id === id);
  if (!id || !verdict) {
    throw new Error(`no fixture verdict for ${product}.${member}`);
  }
  return { status: verdict.status, reasons: verdict.reasons };
}

/** Every demo product × demo member verdict. */
export function demoVerdicts(): Record<
  DemoProduct,
  Record<DemoMember, FixtureVerdict>
> {
  return Object.fromEntries(
    DEMO_PRODUCTS.map((p) => [
      p,
      Object.fromEntries(DEMO_MEMBERS.map((m) => [m, fixtureVerdict(p, m)])),
    ]),
  ) as Record<DemoProduct, Record<DemoMember, FixtureVerdict>>;
}

export type FixtureLabel = {
  name: string;
  claims: string[];
  ingredients: string[];
  /** Per 100 g/ml, as the fixture product holds it; null stays null. */
  per100g: Record<string, number | null>;
};

/** What is printed on the pack: name, claims, ingredients, per-100 g values. */
export function fixtureLabel(product: FixtureProduct): FixtureLabel {
  const p = RESPONSES[product].product;
  return {
    name: p.name ?? "",
    claims: [...(p.claims ?? [])],
    ingredients: [...(p.ingredients ?? [])],
    per100g: { ...(p.per_100g as Record<string, number | null>) },
  };
}

/** The engine's front-of-pack claim checks for a product (report.claims). */
export function fixtureClaims(product: FixtureProduct): ClaimCheck[] {
  return readClaims(RESPONSES[product].report as Record<string, unknown>);
}

/** The engine's report for a product (hidden sugars, high-in, additives...). */
export function fixtureReport(
  product: FixtureProduct,
): Record<string, unknown> {
  return RESPONSES[product].report as Record<string, unknown>;
}
