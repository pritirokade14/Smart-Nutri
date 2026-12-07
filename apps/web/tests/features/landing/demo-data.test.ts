import { readFileSync } from "node:fs";
import { join } from "node:path";
import { describe, expect, it } from "vitest";
import {
  DEMO_MEMBERS,
  DEMO_PRODUCTS,
  demoVerdicts,
  fixtureVerdict,
  HERO_MEMBERS,
  HERO_PRODUCT,
} from "@/features/landing/data/fixtures";

// The landing page's example verdicts must be exactly the rules engine's
// expectations in packages/test-fixtures/expected: status, then reason codes
// and severities in engine order. Nothing on the page is hand-typed.

const EXPECTED = join(process.cwd(), "../../packages/test-fixtures/expected");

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
