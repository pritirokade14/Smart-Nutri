import { useTranslations } from "next-intl";
import type { ReactNode } from "react";
import { Card } from "@/components/ui/Card";
import { DisclaimerFooter } from "@/components/ui/DisclaimerFooter";
import { InfoIcon } from "@/components/ui/icons";
import type { Methodology } from "../api/getMethodology";

type Section = Methodology["sections"][number];
type Source = Methodology["sources"][number];

// Values are shown exactly as the rules engine config sends them (keys are
// config identifiers, numbers in Latin digits); nothing is computed here.
function formatScalar(v: unknown): string {
  if (typeof v === "number") return String(v);
  if (typeof v === "boolean") return v ? "true" : "false";
  if (v === null || v === undefined) return "–";
  return String(v);
}

function isScalar(v: unknown): boolean {
  return v === null || ["string", "number", "boolean"].includes(typeof v);
}

type Translate = ReturnType<typeof useTranslations>;

/** "caution_salt_g" -> "Caution salt g": a readable fallback, never the raw key. */
function humanise(key: string): string {
  const words = key.replace(/_+/g, " ").trim();
  return words.charAt(0).toUpperCase() + words.slice(1);
}

/** A rule key's label: a translated one when we have it, else a humanised fallback. */
function ruleLabel(t: Translate, key: string): string {
  if (/^\d+$/.test(key)) return t("methodology.rule.age_from", { n: key });
  for (const ns of ["methodology.rule", "allergen", "diet"]) {
    const k = `${ns}.${key}`;
    if (t.has(k as never)) return t(k as never);
  }
  return humanise(key);
}

/** Terms, grades and statuses are config words: shown as sent, but spaced. */
function formatWord(v: unknown): string {
  if (typeof v === "string" && /^[a-z]+(_[a-z]+)+$/.test(v)) return humanise(v);
  return formatScalar(v);
}

function Value({ value }: { value: unknown }): ReactNode {
  const t = useTranslations();
  if (isScalar(value)) return <span>{formatWord(value)}</span>;
  if (Array.isArray(value)) {
    if (value.every(isScalar))
      return (
        <span className="break-words">{value.map(formatWord).join(", ")}</span>
      );
    return (
      <ul className="space-y-1">
        {value.map((item) => (
          <li key={JSON.stringify(item)}>
            <Value value={item} />
          </li>
        ))}
      </ul>
    );
  }
  const entries = Object.entries(value as Record<string, unknown>);
  if (entries.length === 0) return <span>–</span>;
  return (
    <dl className="divide-y divide-border-default">
      {entries.map(([k, v]) => {
        const nested = !isScalar(v) && !(Array.isArray(v) && v.every(isScalar));
        return (
          <div
            key={k}
            data-testid="rule-row"
            className={
              nested
                ? "min-h-11 space-y-1 py-2"
                : "flex min-h-11 flex-wrap items-center justify-between gap-x-4 gap-y-1 py-2"
            }
          >
            <dt className="min-w-0 font-medium text-text-secondary">
              {ruleLabel(t, k)}
            </dt>
            <dd
              className={
                nested
                  ? "min-w-0 border-s-2 border-border-default ps-3"
                  : "min-w-0 text-end font-semibold tabular-nums"
              }
            >
              <Value value={v} />
            </dd>
          </div>
        );
      })}
    </dl>
  );
}

function SourceRefs({
  ids,
  sources,
}: {
  ids: readonly string[];
  sources: ReadonlyMap<string, Source>;
}) {
  const t = useTranslations("methodology");
  const known = ids.filter((id) => sources.has(id));
  if (known.length === 0) return null;
  return (
    <p className="text-sm text-text-secondary">
      {t("based_on")}{" "}
      {known.map((id, i) => (
        <span key={id}>
          {i > 0 ? "; " : null}
          <a
            href={`#source-${id}`}
            className="underline underline-offset-4 hover:text-text-primary"
          >
            {sources.get(id)?.title}
          </a>
        </span>
      ))}
    </p>
  );
}

function SectionCard({
  section,
  sources,
}: {
  section: Section;
  sources: ReadonlyMap<string, Source>;
}) {
  const t = useTranslations("methodology");
  const key = `section.${section.id}`;
  const title = t.has(`${key}.title`) ? t(`${key}.title`) : section.id;
  const ids = [
    ...new Set([
      ...(section.threshold_sources ?? []),
      ...(section.rationale_sources ?? []),
    ]),
  ];
  return (
    <Card
      as="section"
      data-testid={`methodology-${section.id}`}
      aria-labelledby={`m-${section.id}`}
      className="space-y-3"
    >
      <h2
        id={`m-${section.id}`}
        className="text-lg font-semibold text-text-primary"
      >
        {title}
      </h2>
      {t.has(`${key}.description`) ? (
        <p className="text-md text-text-primary">{t(`${key}.description`)}</p>
      ) : null}
      <details className="rounded-md bg-surface-muted px-3 text-sm">
        <summary className="flex min-h-11 cursor-pointer items-center font-semibold text-text-primary">
          {t("values")}
        </summary>
        <div className="pb-2 text-text-primary">
          <Value value={section.thresholds} />
        </div>
      </details>
      <SourceRefs ids={ids} sources={sources} />
    </Card>
  );
}

/**
 * "How we score" (F12): every rule section from GET /v1/methodology with its
 * live values and sources. Public: generic rules only, no personal data.
 * Unverified source links are labelled and never followed for ranking.
 */
export function MethodologyView({ data }: { data: Methodology }) {
  const t = useTranslations();
  const sources = new Map(data.sources.map((s) => [s.id, s]));
  return (
    <>
      <header className="space-y-3">
        <h1 className="text-2xl font-bold text-text-primary sm:text-3xl">
          {t("methodology.title")}
        </h1>
        <p className="text-md text-text-primary">{t("methodology.intro")}</p>
        {data.pending_clinician_review ? (
          <p
            data-testid="pending-review"
            className="flex items-start gap-2 rounded-md border border-border-default bg-surface-muted px-3 py-2 text-md font-medium text-text-primary"
          >
            <InfoIcon className="mt-1 size-4 shrink-0" />
            <span>{t("methodology.pending_review")}</span>
          </p>
        ) : null}
        <DisclaimerFooter />
      </header>
      {data.sections.map((s) => (
        <SectionCard key={s.id} section={s} sources={sources} />
      ))}
      <Card
        as="section"
        data-testid="methodology-food_data"
        aria-labelledby="m-food_data"
        className="space-y-3"
      >
        <h2
          id="m-food_data"
          className="text-lg font-semibold text-text-primary"
        >
          {t("methodology.food_data.title")}
        </h2>
        <p className="text-md text-text-primary">
          {t("methodology.food_data.body")}
        </p>
      </Card>
      <section aria-labelledby="sources-title" className="space-y-3">
        <h2
          id="sources-title"
          className="text-lg font-semibold text-text-primary"
        >
          {t("methodology.sources_title")}
        </h2>
        <ul data-testid="sources" className="space-y-2 text-sm">
          {data.sources.map((s) => (
            <li
              key={s.id}
              id={`source-${s.id}`}
              data-testid={`source-${s.id}`}
              className="space-y-0.5"
            >
              <p className="font-medium text-text-primary">{s.title}</p>
              {s.url ? (
                <a
                  href={s.url}
                  rel="nofollow noopener noreferrer"
                  target="_blank"
                  className="break-all text-text-secondary underline underline-offset-4"
                >
                  {s.url}
                </a>
              ) : null}
            </li>
          ))}
        </ul>
      </section>
      <p className="text-sm text-text-secondary">
        {t("methodology.version", { version: data.version })}
      </p>
    </>
  );
}
