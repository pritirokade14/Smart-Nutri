import { toneOf, type VerdictStatus } from "@/components/ui/verdict-tone";
import {
  displayReasons,
  reasonText,
  type Translator,
} from "@/features/analysis/lib/reasons";
import {
  claimReasonText,
  formatAmount,
  NUTRITION_ROWS,
} from "@/features/analysis/lib/report";
import {
  CLAIM_PRODUCTS,
  type ClaimProduct,
  DEMO_MEMBERS,
  DEMO_PRODUCTS,
  type DemoMember,
  type DemoProduct,
  demoVerdicts,
  type FixtureVerdict,
  fixtureClaims,
  fixtureLabel,
  fixtureReport,
  fixtureVerdict,
  HERO_MEMBERS,
  HERO_PRODUCT,
  type HeroMember,
} from "./fixtures";

// Turns the fixture data into the strings the landing page shows, on the
// server, with the same renderers the result page uses (reasonText for
// reason.* / reason_variant.*, claimReasonText for claim_reason.*). The
// client islands receive plain strings and statuses; they never see a
// reason code they would have to interpret, and never decide anything.

export type ReasonLineView = { code: string; severity: string; text: string };

export type VerdictView = {
  /** The engine's status, narrowed for rendering (anything else → unknown). */
  status: VerdictStatus;
  statusLabel: string;
  reasons: ReasonLineView[];
};

export type ClaimView = {
  claim: string;
  label: string;
  verdict: "supported" | "contradicted" | "unverifiable";
  verdictLabel: string;
  reason: string | null;
};

function verdictView(
  t: Translator,
  locale: string,
  v: FixtureVerdict,
): VerdictView {
  const status = toneOf(v.status);
  return {
    status,
    statusLabel: t(`status.${status}`),
    reasons: displayReasons(v.reasons).map((r) => ({
      code: r.code,
      severity: r.severity,
      text: reasonText(t, r, locale),
    })),
  };
}

function claimViews(t: Translator, product: ClaimProduct | DemoProduct) {
  return fixtureClaims(product)
    .filter((c) => t.has(`claim.${c.claim}`))
    .map(
      (c): ClaimView => ({
        claim: c.claim,
        label: t(`claim.${c.claim}`),
        verdict: c.verdict,
        verdictLabel: t(`claim_verdict.${c.verdict}`),
        reason: claimReasonText(t, c),
      }),
    );
}

// ---------------------------------------------------------------- hero

export type LabelRow = { key: string; label: string; value: string };
export type IngredientView = { text: string; mark: FoundKey | null };
export type FoundKey = "maltodextrin" | "palm" | "salt";
export type FoundRow = { key: FoundKey; word: string; note: string };

export type HeroLabel = {
  /** Printed on the front of the pack (fixture data, not UI copy). */
  packName: string;
  packClaim: string;
  nutritionTitle: string;
  ingredientsTitle: string;
  rows: LabelRow[];
  ingredients: IngredientView[];
};

/** Which ingredient carries each highlight on the back of the pack. */
const MARKS: Record<FoundKey, string> = {
  maltodextrin: "maltodextrin",
  palm: "palm",
  salt: "salt",
};

export function heroLabel(t: Translator): HeroLabel {
  const label = fixtureLabel(HERO_PRODUCT);
  const rows = NUTRITION_ROWS.flatMap((key) => {
    const value = formatAmount(label.per100g[key]);
    return value === null
      ? []
      : [{ key, label: t(`confirm.field.${key}`), value }];
  });
  const ingredients = label.ingredients.map((text) => {
    const mark =
      (Object.keys(MARKS) as FoundKey[]).find((k) =>
        new RegExp(`\\b${MARKS[k]}\\b`).test(text),
      ) ?? null;
    return { text, mark };
  });
  return {
    packName: label.name,
    packClaim: label.claims[0] ?? "",
    nutritionTitle: t("result.nutrition_title"),
    ingredientsTitle: t("result.ingredients"),
    rows,
    ingredients,
  };
}

/**
 * "What SmartNutri found": three facts the engine's report states about the
 * hero pack. Each is read from the report or the label; the function throws
 * at build time if the fixture stops saying it, so the page can't drift.
 */
export function heroFound(t: Translator): FoundRow[] {
  const report = fixtureReport(HERO_PRODUCT);
  const label = fixtureLabel(HERO_PRODUCT);
  const hidden = report.hidden_sugars as string[] | undefined;
  const highIn = report.high_in as string[] | undefined;
  const satFat = formatAmount(label.per100g.sat_fat_g);
  const salt = formatAmount(label.per100g.salt_g);
  if (!hidden?.includes("maltodextrin") || !highIn?.includes("sat_fat")) {
    throw new Error("sf_biscuit fixture no longer reports the hero findings");
  }
  if (satFat === null || salt === null) {
    throw new Error("sf_biscuit fixture lost its sat fat or salt value");
  }
  return [
    {
      key: "maltodextrin",
      word: t("landing.hero.found.maltodextrin"),
      note: t("landing.hero.found.maltodextrin_note"),
    },
    {
      key: "palm",
      word: t("landing.hero.found.palm"),
      note: t("landing.hero.found.palm_note", { value: satFat }),
    },
    {
      key: "salt",
      word: t("landing.hero.found.salt"),
      note: t("landing.hero.found.salt_note", { value: salt }),
    },
  ];
}

export type HeroAnswer = {
  member: HeroMember;
  goal: string;
  verdict: VerdictView;
};

export function heroAnswers(t: Translator, locale: string): HeroAnswer[] {
  return HERO_MEMBERS.map((member) => ({
    member,
    goal: t(`landing.hero.goal.${member}`),
    verdict: verdictView(t, locale, fixtureVerdict(HERO_PRODUCT, member)),
  }));
}

// ---------------------------------------------------------------- demo

export type DemoProductView = {
  id: DemoProduct;
  name: string;
  photoAlt: string;
  /** Printed on the pack (fixture data) for the 3D artwork. */
  packName: string;
  packClaim: string | null;
  claims: ClaimView[];
  verdicts: Record<DemoMember, VerdictView>;
};

export type DemoPersonView = { id: DemoMember; label: string; detail: string };

export type DemoView = {
  products: DemoProductView[];
  people: DemoPersonView[];
};

export function demoView(t: Translator, locale: string): DemoView {
  const all = demoVerdicts();
  return {
    products: DEMO_PRODUCTS.map((id) => {
      const label = fixtureLabel(id);
      return {
        id,
        name: t(`landing.demo.product.${id}`),
        photoAlt: t(`landing.demo.photo_alt.${id}`),
        packName: label.name,
        packClaim: label.claims[0] ?? null,
        claims: claimViews(t, id),
        verdicts: Object.fromEntries(
          DEMO_MEMBERS.map((m) => [m, verdictView(t, locale, all[id][m])]),
        ) as Record<DemoMember, VerdictView>,
      };
    }),
    people: DEMO_MEMBERS.map((id) => ({
      id,
      label: t(`landing.demo.person.${id}`),
      detail: t(`landing.demo.person_detail.${id}`),
    })),
  };
}

// ---------------------------------------------------------------- claims

export type ClaimCardView = {
  product: ClaimProduct;
  alt: string;
  ingredients: { text: string; mark: boolean }[];
  check: ClaimView;
};

export function claimCards(t: Translator): ClaimCardView[] {
  return CLAIM_PRODUCTS.flatMap((product) => {
    const label = fixtureLabel(product);
    const report = fixtureReport(product);
    const hidden = new Set(
      (report.hidden_sugars as string[] | undefined) ?? [],
    );
    // The whey pack carries two checks; the "100% whey" one is the claim
    // printed largest on the pack, so the card shows that.
    const checks = claimViews(t, product);
    const check =
      checks.find((c) => c.claim === "whey_only") ?? checks[0] ?? null;
    if (!check) return [];
    return [
      {
        product,
        alt: t(`landing.claims.alt.${product}`),
        ingredients: label.ingredients.map((text) => ({
          text,
          mark: hidden.has(text),
        })),
        check,
      },
    ];
  });
}

/** Sugars per 100 g on the hero pack, for the claims headline. */
export function heroSugars(): string {
  const v = formatAmount(fixtureLabel(HERO_PRODUCT).per100g.sugars_g);
  if (v === null) throw new Error("sf_biscuit fixture lost its sugars value");
  return v;
}
