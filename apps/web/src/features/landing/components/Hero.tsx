import { useLocale, useTranslations } from "next-intl";
import type { Translator } from "@/features/analysis/lib/reasons";
import { heroAnswers, heroFound, heroLabel } from "../data/content";
import { StatusPill } from "./StatusPill";

const STAGES = ["pick", "turn", "scan", "answer"] as const;

/**
 * Section 2: the pinned pack story. Server-rendered in its final state (the
 * label, what we found, three answers), so it reads without JavaScript, on
 * phones and with reduced motion. On a desktop with a fine pointer the
 * Stage island draws the 3D pack over [data-lp-gl="hero"] and scrubs the
 * cards in as you scroll.
 */
export function Hero({ locale }: { locale: string }) {
  const t = useTranslations() as unknown as Translator;
  const l = useTranslations("landing.hero");
  const lang = useLocale();
  const label = heroLabel(t);
  const found = heroFound(t);
  const answers = heroAnswers(t, lang);
  return (
    // The pin wrapper is rendered here so pinning never moves the section in
    // the DOM (a move would restart the headline's CSS entrance).
    <div data-lp-hero-spacer>
      <section
        id="hero"
        data-lp-hero
        aria-labelledby="hero-title"
        className="lp-hero lp-px"
      >
        <div className="lp-hero-grid">
          <div className="lp-hero-copy">
            <h1 id="hero-title" className="lp-h1">
              <span className="lp-h1-inner">{l("title")}</span>
            </h1>
            <p className="lp-lead">{l("lead")}</p>
            <div className="lp-hero-ctas flex flex-wrap gap-3">
              <a
                href={`/${locale}/sign-in`}
                data-magnetic
                className="lp-btn lp-btn-primary"
              >
                <span>{l("cta_start")}</span>
              </a>
              <a href="#demo" data-magnetic className="lp-btn lp-btn-ghost">
                <span>{l("cta_demo")}</span>
              </a>
            </div>
            <ol className="lp-stages" aria-label={l("stages_label")}>
              {STAGES.map((s, i) => (
                <li
                  key={s}
                  data-stage={i}
                  className={i === 0 ? "on" : undefined}
                >
                  {l(`stage.${s}`)}
                </li>
              ))}
            </ol>
          </div>

          <div className="lp-stage" data-lp-hero-stage data-cursor="scan">
            {/* The label as real text: the static picture, and what screen
              readers get when the 3D pack draws over it. */}
            <article
              className="lp-label"
              data-lp-label
              aria-labelledby="lp-label-title"
            >
              <h2 id="lp-label-title" className="sr-only">
                {l("label_title")}
              </h2>
              <p className="lp-label-h">{label.nutritionTitle}</p>
              <dl className="lp-label-rows">
                {label.rows.map((r) => (
                  <div key={r.key}>
                    <dt>{r.label}</dt>
                    <dd>{r.value}</dd>
                  </div>
                ))}
              </dl>
              <p className="lp-label-h">{label.ingredientsTitle}</p>
              <p className="lp-label-ing">
                {label.ingredients.map((ing, i) => (
                  <span key={ing.text}>
                    {ing.mark ? (
                      <mark data-mark={ing.mark}>{ing.text}</mark>
                    ) : (
                      ing.text
                    )}
                    {i < label.ingredients.length - 1 ? ", " : ""}
                  </span>
                ))}
              </p>
            </article>

            <div
              data-lp-gl="hero"
              role="img"
              aria-label={l("canvas_label")}
              className="lp-gl-anchor"
            />

            <div className="lp-card lp-found" data-lp-found>
              <p className="lp-card-t">{l("found_title")}</p>
              <ul className="space-y-1.5">
                {found.map((f) => (
                  <li key={f.key} data-found={f.key} className="lp-found-row">
                    <span className="lp-found-dot" data-found-dot={f.key} />
                    <span className="min-w-0">
                      <span className="block font-semibold">{f.word}</span>
                      <span className="block text-sm text-lp-muted">
                        {f.note}
                      </span>
                    </span>
                  </li>
                ))}
              </ul>
            </div>

            <div className="lp-card lp-answer" data-lp-answer>
              <p className="lp-answer-t font-display">{l("answer_title")}</p>
              <ul className="divide-y divide-lp-line">
                {answers.map((a) => {
                  const why = a.verdict.reasons[0]?.text;
                  return (
                    <li
                      key={a.member}
                      data-member={a.member}
                      className="space-y-1 py-2.5 first:pt-0 last:pb-0"
                    >
                      <div className="flex items-center justify-between gap-3">
                        <span className="font-semibold">{a.goal}</span>
                        <StatusPill
                          status={a.verdict.status}
                          label={a.verdict.statusLabel}
                        />
                      </div>
                      <p className="text-sm text-lp-muted">
                        {why ?? t("landing.demo.no_reasons")}
                      </p>
                    </li>
                  );
                })}
              </ul>
              <p className="lp-fine">
                {l("answer_note")} {t("common.disclaimer")}
              </p>
            </div>
          </div>
        </div>
        <p className="lp-hint" aria-hidden="true">
          {l("scroll_hint")}
        </p>
      </section>
    </div>
  );
}
