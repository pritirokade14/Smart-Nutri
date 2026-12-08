import { readFileSync } from "node:fs";
import { join } from "node:path";
import { describe, expect, it } from "vitest";
import {
  CLAIM_PRODUCTS,
  DEMO_MEMBERS,
  DEMO_PRODUCTS,
  demoVerdicts,
  fixtureClaims,
  fixtureVerdict,
  HERO_MEMBERS,
  HERO_PRODUCT,
} from "@/features/landing/data/fixtures";

// The landing page's example verdicts must be exactly the rules engine's
// expectations in packages/test-fixtures/expected: status, then reason codes
// and severities in engine order. Nothing on the page is hand-typed.

const FIXTURES = join(process.cwd(), "../../packages/test-fixtures");
const EXPECTED = join(FIXTURES, "expected");

type Expected = {
  status: string;
  reasons: { code: string; severity: string }[];
};

const expected = (product: string, member: string): Expected =>
  JSON.parse(
    readFileSync(join(EXPECTED, `${product}.${member}.json`), "utf8"),
  ) as Expected;

const shape = (v: { status: string; reasons: Expected["reasons"] }) => ({
  status: v.status,
  reasons: v.reasons.map((r) => ({ code: r.code, severity: r.severity })),
});

describe("landing demo data", () => {
  const all = demoVerdicts();

  for (const product of DEMO_PRODUCTS) {
    for (const member of DEMO_MEMBERS) {
      it(`${product}.${member} equals expected/`, () => {
        expect(shape(all[product][member])).toEqual(expected(product, member));
      });
    }
  }

  for (const member of HERO_MEMBERS) {
    it(`hero ${HERO_PRODUCT}.${member} equals expected/`, () => {
      expect(shape(fixtureVerdict(HERO_PRODUCT, member))).toEqual(
        expected(HERO_PRODUCT, member),
      );
    });
  }

  it("the hero shows the agreed answers: Avoid, Caution, OK", () => {
    expect(
      HERO_MEMBERS.map((m) => fixtureVerdict(HERO_PRODUCT, m).status),
    ).toEqual(["avoid", "caution", "ok"]);
  });
});

// The claims section shows the engine's front-of-pack claim checks as-is.
// Both API responses (analyze and the public product page) carry the same
// report.claims; the landing page must match them exactly.
const reportClaims = (kind: "analyze" | "public", product: string) =>
  (
    JSON.parse(
      readFileSync(
        join(FIXTURES, "responses", kind, `${product}.json`),
        "utf8",
      ),
    ) as { report: { claims: unknown[] } }
  ).report.claims;

describe("landing claim checks", () => {
  for (const product of CLAIM_PRODUCTS) {
    it(`${product} equals report.claims in responses/analyze and responses/public`, () => {
      const claims = fixtureClaims(product);
      expect(claims.length).toBeGreaterThan(0);
      expect(claims).toEqual(reportClaims("analyze", product));
      expect(claims).toEqual(reportClaims("public", product));
    });
  }

  it("shows the agreed outcomes: two contradicted claims, one supported product", () => {
    const tuple = (p: (typeof CLAIM_PRODUCTS)[number]) =>
      fixtureClaims(p).map((c) => [c.claim, c.verdict, c.reason_code]);
    expect(tuple("sf_biscuit")).toEqual([
      ["sugar_free", "contradicted", "exceeds_limit"],
    ]);
    expect(tuple("oats")).toEqual([
      ["high_protein", "contradicted", "below_minimum"],
    ]);
    expect(tuple("whey_powder")).toEqual([
      ["protein_amount", "supported", "ok"],
      ["whey_only", "supported", "ok"],
    ]);
  });
});
