import { useTranslations } from "next-intl";
import { DisclaimerFooter } from "@/components/ui/DisclaimerFooter";
import {
  AlertTriangleIcon,
  CheckCircleIcon,
  QuestionCircleIcon,
} from "@/components/ui/icons";
import type { Translator } from "@/features/analysis/lib/reasons";
import { cn } from "@/lib/cn";
import { claimCards, heroSugars } from "../data/content";
import { LandingImage, type PhotoName } from "./LandingImage";
import { StatusPill } from "./StatusPill";

// ------------------------------------------------------------ intro loader

const BARS = ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l"];
const BARS2 = ["m", "n", "o", "p", "q", "r"];

/**
 * Section 1: barcode lines draw, the name appears, the panel wipes away
 * (pure CSS, 1.45 s, landing.css). Rendered only on the first landing view
 * of a browser session (the sn_intro cookie); hidden with reduced motion.
 */
export function IntroLoader() {
  const t = useTranslations("app");
  return (
    <div className="lp-loader" aria-hidden="true" data-testid="lp-loader">
      <div className="lp-loader-bars">
        {[...BARS, ...BARS2].map((k) => (
          <i key={k} />
        ))}
      </div>
      <p className="lp-loader-logo font-display">{t("name")}</p>
    </div>
  );
}

// ------------------------------------------------------------ how it works

const STEPS: { n: 1 | 2 | 3; photo: PhotoName; alt: string }[] = [
  { n: 1, photo: "step-scan", alt: "scan" },
  { n: 2, photo: "step-check", alt: "check" },
  { n: 3, photo: "step-answer", alt: "answer" },
];

/** Section 4: three step cards that drop and stack as you scroll. */
export function Steps() {
  const t = useTranslations("landing.how");
  const ts = useTranslations("status");
  return (
    <section
      id="how"
      data-lp-steps
      aria-labelledby="how-title"
      className="lp-steps"
    >
      <div className="lp-steps-pin">
        <h2 id="how-title" className="lp-h2 lp-px lp-steps-title">
          {t("title")}
        </h2>
        <ol className="lp-steps-stack">
          {STEPS.map(({ n, photo, alt }) => (
            <li key={n} className={`lp-step lp-step-${n}`} data-step={n}>
              <LandingImage
                name={photo}
                alt={t(`alt.${alt}`)}
                sizes="(min-width: 768px) 45vw, 92vw"
                className="lp-step-img"
              />
              <div className="lp-step-body">
                <p className="lp-step-n font-display" aria-hidden="true">
                  {n}
                </p>
                <p className="lp-step-label">{t("step_label", { n })}</p>
                <h3 className="lp-step-title font-display">
                  {t(`step${n}_title`)}
                </h3>
                <p className="lp-step-text">
                  {n === 3
                    ? t("step3_body", {
                        ok: ts("ok"),
                        caution: ts("caution"),
                        avoid: ts("avoid"),
                        unknown: ts("unknown"),
                      })
                    : t(`step${n}_body`)}
                </p>
              </div>
            </li>
          ))}
        </ol>
      </div>
    </section>
  );
}

// ------------------------------------------------------------ claims

const CLAIM_PHOTO = {
  sf_biscuit: "claim-whole-wheat",
  oats: "claim-sugar-free",
  whey_powder: "people-young",
} as const satisfies Record<string, PhotoName>;

// Same look as the result page's ClaimsSection: a claim check is about the
// pack's wording, so it never uses the green tone.
const CLAIM_LOOK = {
  supported: { Icon: CheckCircleIcon, tone: undefined },
  contradicted: { Icon: AlertTriangleIcon, tone: "caution" },
  unverifiable: { Icon: QuestionCircleIcon, tone: "unknown" },
} as const;

/** Section 5: the engine's claim checks on three fixture packs, side-scrolling. */
export function Claims() {
  const t = useTranslations() as unknown as Translator;
  const l = useTranslations("landing.claims");
  const cards = claimCards(t);
  return (
    <section
      id="claims"
      data-lp-claims
      aria-labelledby="claims-title"
      className="lp-claims"
    >
      <div className="lp-px lp-claims-head">
        <h2 id="claims-title" className="lp-h2 lp-h2-big">
          {l("title", { claim: t("claim.sugar_free"), value: heroSugars() })}
        </h2>
        <p className="mt-5 max-w-2xl text-lg text-lp-muted">{l("body")}</p>
      </div>
      <div className="lp-claims-viewport">
        <ul className="lp-htrack" data-lp-htrack>
          {cards.map((c, i) => {
            const { Icon, tone } = CLAIM_LOOK[c.check.verdict];
            return (
              <li
                key={c.product}
                data-tilt
                data-claim-verdict={c.check.verdict}
                className={cn("lp-ccard", `lp-ccard-${i + 1}`)}
              >
                <LandingImage
                  name={CLAIM_PHOTO[c.product]}
                  alt={c.alt}
                  sizes="(min-width: 768px) 34rem, 85vw"
                  className="lp-ccard-img"
                />
                <div className="lp-ccard-b">
                  <p className="lp-ccard-on">{l("on_front")}</p>
                  <p className="lp-ccard-claim font-display">
                    <q>{c.check.label}</q>
                  </p>
                  <p className="lp-ccard-lab">{t("result.ingredients")}</p>
                  <p className="lp-ccard-ing">
                    {c.ingredients.map((ing, k) => (
                      <span key={ing.text}>
                        {ing.mark ? <mark>{ing.text}</mark> : ing.text}
                        {k < c.ingredients.length - 1 ? ", " : ""}
                      </span>
                    ))}
                  </p>
                  <p
                    data-verdict={tone}
                    className={cn(
                      "flex items-start gap-2 font-semibold",
                      tone ? "text-(--verdict-color)" : "text-lp-ink",
                    )}
                  >
                    <Icon className="mt-0.5 size-5 shrink-0" />
                    <span>{c.check.verdictLabel}</span>
                  </p>
                  {c.check.reason ? (
                    <p className="mt-1.5 text-md text-lp-muted">
                      {c.check.reason}
                    </p>
                  ) : null}
                </div>
              </li>
            );
          })}
        </ul>
      </div>
    </section>
  );
}

// ------------------------------------------------------------ portal

/**
 * Section 7a: a huge word; scrolling zooms through the counter of its "O"
 * into the deep trust section. hi and mr have no Latin O, so the Motion
 * island uses a circular mask zoom instead (data-mode="circle").
 * Decorative: the trust heading that follows carries the meaning.
 */
export function Portal() {
  const t = useTranslations("landing.portal");
  const word = t("word");
  const at = word.search(/[Oo]/);
  return (
    <section
      className="lp-portal"
      data-lp-portal
      data-mode={at >= 0 ? "o" : "circle"}
      aria-hidden="true"
    >
      <div className="lp-portal-pin">
        <p className="lp-portal-word font-display" data-portal-word>
          {at >= 0 ? (
            <>
              {word.slice(0, at)}
              <span className="lp-portal-o" data-portal-o>
                {word[at]}
                <span className="lp-portal-disc" data-portal-disc />
                <span className="lp-portal-base" data-portal-base />
              </span>
              {word.slice(at + 1)}
            </>
          ) : (
            word
          )}
        </p>
        <span className="lp-portal-circle" data-portal-circle />
      </div>
    </section>
  );
}

// ------------------------------------------------------------ trust

/** Section 7b: the deep section. Rules decide, AI only explains. */
export function Trust({ locale }: { locale: string }) {
  const t = useTranslations();
  const l = useTranslations("landing.trust");
  return (
    <section
      id="trust"
      data-lp-trust
      aria-labelledby="trust-title"
      className="lp-trust lp-px"
    >
      <h2 id="trust-title" className="lp-trust-h font-display" data-lp-split>
        <span className="block">{l("title_1")}</span>
        <span className="block lp-trust-h2">{l("title_2")}</span>
      </h2>
      <p className="lp-trust-body">{l("body")}</p>
      <ul className="lp-tcards">
        <li className="lp-tcard lp-tcard-1" data-tilt>
          <StatusPill
            status="unknown"
            label={t("status.unknown")}
            className="lp-tcard-pill"
          />
          <h3 className="font-display">{l("unknown_title")}</h3>
          <p>{l("unknown_body", { unknown: t("status.unknown") })}</p>
        </li>
        <li className="lp-tcard lp-tcard-2" data-tilt>
          <h3 className="font-display">{l("advice_title")}</h3>
          <p>{l("advice_body")}</p>
        </li>
        <li className="lp-tcard lp-tcard-3" data-tilt>
          <h3 className="font-display">{l("india_title")}</h3>
          <p>{l("india_body")}</p>
        </li>
      </ul>
      <div className="lp-trust-foot">
        <p>{t("methodology.pending_review")}</p>
        <a href={`/${locale}/how-we-score`} className="lp-link" data-magnetic>
          <span>{l("rules_link")}</span>
        </a>
      </div>
    </section>
  );
}

// ------------------------------------------------------------ CTA

/** Section 8: the call to action with a magnetic button, then the disclaimer. */
export function Cta({ locale }: { locale: string }) {
  const t = useTranslations();
  const l = useTranslations("landing.cta");
  return (
    <section id="cta" aria-labelledby="cta-title" className="lp-cta">
      <div className="lp-cta-photo" data-cursor="scan">
        <LandingImage
          name="cta-evening"
          alt={l("photo_alt")}
          sizes="(min-width: 1024px) 50vw, 100vw"
          className="size-full object-cover"
        />
      </div>
      <div className="lp-cta-copy">
        <h2 id="cta-title" className="lp-h2 lp-h2-big">
          {l("title")}
        </h2>
        <p className="mt-5 text-lg text-lp-muted">{l("body")}</p>
        <div className="mt-9 flex flex-wrap items-center gap-4">
          <a
            href={`/${locale}/sign-in`}
            data-magnetic
            className="lp-btn lp-btn-primary lp-btn-xl"
          >
            <span>{t("landing.hero.cta_start")}</span>
          </a>
          <a
            href={`/${locale}/how-we-score`}
            data-magnetic
            className="lp-btn lp-btn-ghost"
          >
            <span>{t("nav.how_we_score")}</span>
          </a>
        </div>
        <DisclaimerFooter className="mt-12 max-w-md" />
      </div>
    </section>
  );
}
