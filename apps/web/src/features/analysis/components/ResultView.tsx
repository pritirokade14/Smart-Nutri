"use client";

import { useRouter } from "next/navigation";
import { hasLocale, useLocale, useTranslations } from "next-intl";
import { useEffect } from "react";
import { pageClass } from "@/components/shell/page";
import { buttonClass } from "@/components/ui/Button";
import { Card } from "@/components/ui/Card";
import { chipClass } from "@/components/ui/Chip";
import { DisclaimerFooter } from "@/components/ui/DisclaimerFooter";
import { ErrorState } from "@/components/ui/ErrorState";
import { CameraIcon, ScanIcon } from "@/components/ui/icons";
import { Skeleton } from "@/components/ui/Skeleton";
import { LogMealButton } from "@/features/meals/components/LogMealButton";
import type { LogMealProduct } from "@/features/meals/components/LogMealDialog";
import type { ProductRef } from "@/features/product/api/products";
import { Alternatives } from "@/features/product/components/Alternatives";
import { ProductImage } from "@/features/product/components/ProductImage";
import {
  hasProteinFacts,
  readNutriscoreReason,
} from "@/features/protein/lib/reportProtein";
import { ReportButton } from "@/features/reports/components/ReportDialog";
import { normalizeBarcode } from "@/features/scan/lib/barcode";
import { ResultShare } from "@/features/share/ResultShare";
import { isVoiceEnabled, VoiceAsk } from "@/features/voice/components/VoiceAsk";
import { routing } from "@/i18n/routing";
import { track } from "@/lib/analytics";
import {
  type AnalyzeOut,
  analyzeErrorView,
  normalizeProductId,
  useAnalyze,
} from "../api/useAnalyzeBarcode";
import { memberLabel } from "../lib/memberLabel";
import { readClaims } from "../lib/report";
import { ClaimsSection } from "./ClaimsSection";
import { ExplanationCard } from "./ExplanationCard";
import { GradeChip } from "./GradeChip";
import { NutritionTable } from "./NutritionTable";
import { OffAttribution } from "./OffAttribution";
import { ProteinFacts } from "./ProteinFacts";
import { memberCardId, SuitsStrip } from "./SuitsStrip";
import { VerdictCard } from "./VerdictCard";

const HIGH_IN = new Set(["sugar", "fat", "sat_fat", "salt"]);

// The report is an untyped object in the contract; read only what we render.
function readReport(report: AnalyzeOut["report"]) {
  const ns = report.nutriscore as { grade?: unknown } | null | undefined;
  const grade = typeof ns?.grade === "string" ? ns.grade : null;
  const highIn = Array.isArray(report.high_in)
    ? (report.high_in as unknown[]).filter(
        (k): k is string => typeof k === "string" && HIGH_IN.has(k),
      )
    : [];
  return { grade, highIn };
}

function Analysis({
  data,
  barcode,
}: {
  data: AnalyzeOut;
  barcode: string | null;
}) {
  const t = useTranslations();
  const { product } = data;
  const { grade, highIn } = readReport(data.report);
  const gradeReason = readNutriscoreReason(data.report);
  // Only how many cards were shown: never statuses, reasons or names.
  const memberCount = data.verdicts.length;
  useEffect(() => {
    track("verdicts_shown", { member_count: memberCount });
  }, [memberCount]);
  const offBarcode = product.barcode ?? barcode;
  // Logging needs exactly one product reference: our id, else the barcode.
  const logProduct: LogMealProduct | null =
    product.product_id || offBarcode
      ? {
          productId: product.product_id,
          barcode: product.product_id ? null : offBarcode,
          name: product.name ?? offBarcode ?? "",
          servingSizeG: product.serving_size_g,
        }
      : null;
  // F10, behind NEXT_PUBLIC_FEATURE_VOICE: a saved product by id, otherwise
  // the barcode (Open Food Facts products have no product_id).
  const voice = isVoiceEnabled();
  const voiceProduct = product.product_id
    ? { productId: product.product_id }
    : offBarcode
      ? { barcode: offBarcode }
      : null;
  const members = data.verdicts.map((v) => ({
    id: v.member_id,
    name: v.member_name,
    isPrimary: v.is_primary,
    relation: v.relation,
  }));
  // Alternatives use the same product reference as voice.
  const altRef: ProductRef | null = voiceProduct;
  const title = product.name ?? product.barcode ?? barcode ?? "";
  return (
    <>
      <Card as="section" className="space-y-5" data-testid="result-hero">
        <header className="flex items-center gap-4">
          <ProductImage src={product.image_url} name={title} />
          <div className="min-w-0 space-y-1">
            <h1 className="text-2xl leading-tight font-bold break-words text-text-primary">
              {title}
            </h1>
            {product.brand ? (
              <p className="text-md text-text-secondary">{product.brand}</p>
            ) : null}
          </div>
        </header>
        <SuitsStrip verdicts={data.verdicts} />
      </Card>

      {/* Two columns from 1024px: the member cards (and what follows them)
          on the left, a sticky panel with the product facts on the right.
          One column below that, in DOM order. Grid rows have no gap at lg
          (items carry their own margin) so unused spanned rows add nothing. */}
      <div className="grid gap-6 lg:grid-cols-[minmax(0,1fr)_18rem] lg:gap-x-8 lg:gap-y-0">
        {/* One card per member, in the order the API sent them. */}
        <section
          aria-labelledby="members-title"
          className="space-y-3 lg:col-start-1 lg:mb-6"
        >
          {data.verdicts.length > 0 ? (
            <h2
              id="members-title"
              className="text-title font-semibold text-text-primary"
            >
              {t("result.family_title")}
            </h2>
          ) : null}
          {data.verdicts.map((v, i) => {
            const name = memberLabel(v, t);
            const actions =
              logProduct || (voice && voiceProduct) ? (
                <>
                  {logProduct ? (
                    <LogMealButton
                      product={logProduct}
                      members={members}
                      memberId={v.member_id}
                      memberName={name}
                    />
                  ) : null}
                  {voice && voiceProduct ? (
                    <div className="w-full">
                      <VoiceAsk
                        memberId={v.member_id}
                        product={voiceProduct}
                        memberName={name}
                      />
                    </div>
                  ) : null}
                </>
              ) : null;
            return (
              <div key={v.member_id} data-testid="member-result">
                <VerdictCard
                  verdict={v}
                  id={memberCardId(v.member_id)}
                  index={i}
                  footer={actions}
                />
              </div>
            );
          })}
        </section>

        <div className="empty:hidden lg:col-start-1 lg:mb-6">
          <ExplanationCard
            explanation={data.explanation}
            verdicts={data.verdicts}
          />
        </div>

        <aside
          aria-label={t("result.facts_label")}
          className="space-y-4 lg:sticky lg:top-24 lg:col-start-2 lg:row-span-6 lg:row-start-1 lg:self-start"
        >
          <Card as="section" className="space-y-4">
            <GradeChip grade={grade} reason={gradeReason} />
            {highIn.length > 0 ? (
              <section className="space-y-2">
                <h2 className="text-sm font-semibold text-text-secondary">
                  {t("result.high_in_title")}
                </h2>
                <ul className="flex flex-wrap gap-2">
                  {highIn.map((k) => (
                    <li key={k} className={chipClass}>
                      {t(`high_in.${k}`)}
                    </li>
                  ))}
                </ul>
              </section>
            ) : null}
          </Card>

          <NutritionTable per100g={product.per_100g} />

          {hasProteinFacts(data.report) ? (
            <ProteinFacts report={data.report} />
          ) : null}

          <ClaimsSection checks={readClaims(data.report)} />
        </aside>

        <div className="lg:col-start-1 lg:mb-6">
          <ResultShare
            productName={product.name ?? offBarcode ?? ""}
            grade={grade}
            barcode={offBarcode}
            verdicts={data.verdicts}
          />
        </div>

        {altRef ? (
          <div className="empty:hidden lg:col-start-1 lg:mb-6">
            <Alternatives productRef={altRef} members={members} />
          </div>
        ) : null}

        <div className="space-y-4 empty:hidden lg:col-start-1">
          {product.attribution != null && offBarcode ? (
            <OffAttribution barcode={offBarcode} />
          ) : null}

          {/* F14: only our own catalogue can be reported (reports reference
              products.id; an Open Food Facts product has no product_id). */}
          {product.product_id ? (
            <div>
              <ReportButton productId={product.product_id} />
            </div>
          ) : null}
        </div>
      </div>
    </>
  );
}

/**
 * While the API checks the product: a visible page title, then placeholders
 * shaped like what is coming (the product header with its chip strip, and
 * two member cards with a header band). Statuses are never faked: the
 * placeholders are plain grey blocks.
 */
function ResultSkeleton() {
  const t = useTranslations();
  return (
    <div className="space-y-6" data-testid="result-loading">
      <p role="status" className="sr-only">
        {t("common.loading")}
      </p>
      <Card as="section" className="space-y-5">
        <div className="flex items-center gap-4">
          <Skeleton className="size-20 shrink-0 rounded-lg sm:size-24" />
          <div className="min-w-0 flex-1 space-y-2">
            <h1 className="text-2xl leading-tight font-bold text-text-primary">
              {t("result.loading_title")}
            </h1>
            <Skeleton className="h-4 w-1/3" />
          </div>
        </div>
        <div className="flex flex-wrap gap-2">
          <Skeleton className="h-11 w-32 rounded-full" />
          <Skeleton className="h-11 w-28 rounded-full" />
          <Skeleton className="h-11 w-24 rounded-full" />
        </div>
      </Card>
      {[0, 1].map((i) => (
        <div
          key={i}
          className="overflow-hidden rounded-lg border border-border-default bg-surface-default shadow-sm"
        >
          <div className="flex items-center justify-between gap-3 bg-surface-muted px-4 py-4 sm:px-5">
            <Skeleton className="h-6 w-1/2 bg-border-default" />
            <Skeleton className="h-9 w-24 rounded-full bg-border-default" />
          </div>
          <div className="space-y-3 px-4 py-4 sm:px-5">
            <Skeleton className="h-4 w-full" />
            <Skeleton className="h-4 w-4/5" />
            <Skeleton className="h-4 w-3/5" />
          </div>
        </div>
      ))}
    </div>
  );
}

type ResultRef =
  | { barcode: string; productId?: undefined }
  | { productId: string; barcode?: undefined };

/**
 * Logged-in result for one barcode, or for a saved product (by id): the API's
 * verdicts, rendered as-is. An unknown barcode (404) goes to the label flow.
 */
export function ResultView(props: ResultRef) {
  const t = useTranslations();
  const locale = useLocale();
  const router = useRouter();
  const language = hasLocale(routing.locales, locale)
    ? locale
    : routing.defaultLocale;
  const byId = props.productId !== undefined;
  const code = byId ? null : normalizeBarcode(props.barcode ?? "");
  const id = byId ? normalizeProductId(props.productId ?? "") : null;
  const query = useAnalyze(
    byId
      ? { productId: props.productId ?? "" }
      : { barcode: props.barcode ?? "" },
    language,
  );
  const notFound =
    !byId &&
    query.isError &&
    analyzeErrorView(query.error).kind === "not_found";
  const labelUrl = code
    ? `/${language}/scan/label?barcode=${encodeURIComponent(code)}`
    : null;

  // F15: an unknown barcode goes straight to label capture, carrying the code.
  useEffect(() => {
    if (notFound && labelUrl) router.replace(labelUrl);
  }, [notFound, labelUrl, router]);

  let body: React.ReactNode;
  if (!byId && code === null) {
    body = <ErrorState message={t("error.invalid_barcode")} />;
  } else if (byId && id === null) {
    body = <ErrorState message={t("error.invalid_product_ref")} />;
  } else if (notFound && labelUrl) {
    body = (
      <a href={labelUrl} className={buttonClass({ size: "lg", block: true })}>
        <CameraIcon />
        {t("notfound.go_to_label")}
      </a>
    );
  } else if (query.isPending) {
    body = <ResultSkeleton />;
  } else if (query.isError) {
    const view = analyzeErrorView(query.error);
    const message = t.has(view.messageKey)
      ? t(view.messageKey)
      : t("error.internal_error");
    body = (
      <ErrorState
        message={message}
        onRetry={view.kind !== "invalid" ? () => query.refetch() : undefined}
        retrying={query.isFetching}
        retryLabel={t("scan.retry")}
      />
    );
  } else {
    body = <Analysis data={query.data} barcode={code} />;
  }

  return (
    <main className={`${pageClass} lg:max-w-none`}>
      {body}
      <footer className="space-y-4 lg:max-w-2xl">
        <DisclaimerFooter />
        <a
          href={`/${language}/how-we-score`}
          className="inline-block text-sm font-semibold text-brand-primary underline underline-offset-4 hover:text-brand-strong"
        >
          {t("methodology.title")}
        </a>
        <a
          href={`/${language}/scan`}
          className={buttonClass({ variant: "outline", block: true })}
        >
          <ScanIcon />
          {t("result.scan_another")}
        </a>
      </footer>
    </main>
  );
}
