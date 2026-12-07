"use client";

import { useLocale, useTranslations } from "next-intl";
import { Fragment, type ReactNode } from "react";
import { pageClass } from "@/components/shell/page";
import { cardClass } from "@/components/ui/Card";
import { DisclaimerFooter } from "@/components/ui/DisclaimerFooter";
import { ErrorState } from "@/components/ui/ErrorState";
import {
  ArrowRightIcon,
  BowlIcon,
  CameraIcon,
  CompareIcon,
  PencilIcon,
  PlusIcon,
  ScaleIcon,
  ScanIcon,
} from "@/components/ui/icons";
import { Skeleton } from "@/components/ui/Skeleton";
import type { MemberOut } from "@/features/members/api/members";
import { errorKey } from "@/features/members/components/ConsentDialog";
import { MemberAvatar } from "@/features/members/components/MemberAvatar";
import { useMembers } from "@/features/members/hooks/useMembers";
import { ModeSwitcher } from "@/features/modes/components/ModeSwitcher";
import { MoreButton } from "@/features/modes/components/MoreMenu";
import { type HomeCard, homeCardsFor } from "@/features/modes/layouts";
import { useActiveMode } from "@/features/modes/useActiveMode";
import { TodayTargetsCard } from "@/features/targets/components/TodayTargetsCard";
import { cn } from "@/lib/cn";
import {
  AllergyCheckCard,
  CustomAlertsSetupCard,
  FamilyStripCard,
} from "./cards/MemberCards";
import { isTipCard, ProteinSwapsCard, TipRow } from "./cards/StaticCards";
import {
  RecentScansCard,
  TodayProteinCard,
  TodaySugarSaltCard,
  WeeklyFamilyCard,
} from "./cards/TodayCards";

// The two other ways to check a product, beside the main Scan panel. The
// same in every mode.
const SECONDARY = [
  { path: "scan/label", Icon: CameraIcon, title: "label.title" },
  { path: "scan/manual", Icon: PencilIcon, title: "label.enter_manually" },
] as const;

// Shortcuts to existing pages, the same in every mode.
const QUICK = [
  { key: "log_food", path: "diary", Icon: BowlIcon },
  { key: "add_member", path: "members/new", Icon: PlusIcon },
  { key: "compare", path: "compare", Icon: CompareIcon },
  { key: "log_weight", path: "diary?view=progress", Icon: ScaleIcon },
] as const;

/** A member's display name: their name, or "You" for the account holder. */
function useMemberName() {
  const t = useTranslations();
  return (m: MemberOut) =>
    m.name || (m.is_primary ? t("members.you_badge") : "");
}

/**
 * The mode's cards, in layouts.json order. Consecutive static tips are
 * drawn as one tip row (presentation only: each tip keeps its card id and
 * its place in the order).
 */
function Cards() {
  const { mode } = useActiveMode();
  const members = useMembers();
  const list = members.data ?? [];
  const primary = list.find((m) => m.is_primary);
  const anyAllergens = list.some((m) => m.allergens.length > 0);
  const render = (card: HomeCard): ReactNode => {
    switch (card) {
      case "allergy_check":
        return <AllergyCheckCard members={members} mode={mode} />;
      case "today_targets":
        return <TodayTargetsCard primary={primary} />;
      case "today_sugar_salt":
        return <TodaySugarSaltCard primary={primary} />;
      case "today_protein":
        return <TodayProteinCard primary={primary} />;
      case "protein_swaps":
        return <ProteinSwapsCard />;
      case "protein_claims_tip":
      case "claims_tip":
      case "not_covered":
      case "unknown_explainer":
        return null; // grouped into a TipRow below
      case "family_strip":
        return <FamilyStripCard members={members} />;
      case "weekly_family":
        return <WeeklyFamilyCard />;
      case "custom_alerts_setup":
        return <CustomAlertsSetupCard members={members} />;
      case "recent_scans":
        return <RecentScansCard primary={primary} />;
    }
  };
  // Group runs of tips, keeping the layout order.
  const groups: (HomeCard | HomeCard[])[] = [];
  for (const card of homeCardsFor(mode, anyAllergens)) {
    const last = groups.at(-1);
    if (isTipCard(card)) {
      if (Array.isArray(last)) last.push(card);
      else groups.push([card]);
    } else groups.push(card);
  }
  return (
    <div className="space-y-4">
      {groups.map((g) =>
        Array.isArray(g) ? (
          <TipRow key={g.join("+")} cards={g.filter(isTipCard)} />
        ) : (
          <div key={g}>{render(g)}</div>
        ),
      )}
    </div>
  );
}

/** "Checking for: Asha · Papa · Riya + Add", linking to Family (every mode). */
function FamilyChips({ members }: { members: MemberOut[] }) {
  const t = useTranslations();
  const locale = useLocale();
  const name = useMemberName();
  return (
    <div
      className="flex flex-wrap items-center gap-x-3 gap-y-2"
      data-testid="home-family-chips"
    >
      <span id="checking-for" className="text-sm text-text-secondary">
        {t("home.checking_for")}
      </span>
      <ul aria-labelledby="checking-for" className="flex flex-wrap gap-2">
        {members.map((m) => (
          <li key={m.id}>
            <a
              href={`/${locale}/family`}
              className="inline-flex min-h-11 items-center gap-2 rounded-full border border-border-default bg-surface-default ps-1.5 pe-3 text-sm font-medium text-text-primary hover:bg-surface-muted"
            >
              <MemberAvatar id={m.id} name={name(m)} size="sm" />
              {name(m)}
            </a>
          </li>
        ))}
        <li>
          <a
            href={`/${locale}/members/new`}
            aria-label={t("members.add")}
            className="inline-flex min-h-11 items-center gap-1.5 rounded-full border border-dashed border-border-strong px-3 text-sm font-semibold text-brand-primary hover:bg-brand-soft"
          >
            <PlusIcon className="size-4 shrink-0" />
            {t("home.add_member_short")}
          </a>
        </li>
      </ul>
    </div>
  );
}

/** "Focus: Weight loss · Change" (the focus is edited in Profile). */
function FocusLine() {
  const t = useTranslations();
  const locale = useLocale();
  const { mode } = useActiveMode();
  return (
    <p className="flex flex-wrap items-center gap-x-2 text-sm text-text-secondary">
      <span data-testid="home-focus">
        {t("home.focus", { mode: t(`modes.name.${mode}`) })}
      </span>
      <a
        href={`/${locale}/profile`}
        aria-label={t("home.focus_change_label")}
        className="inline-flex min-h-11 items-center font-semibold text-brand-primary underline-offset-4 hover:underline"
      >
        {t("home.focus_change")}
      </a>
    </p>
  );
}

/** The main Scan panel and the two smaller ways in. */
function ScanActions() {
  const t = useTranslations();
  const locale = useLocale();
  return (
    <section className="space-y-3" data-testid="home-scan">
      <a
        href={`/${locale}/scan`}
        className="group flex items-center gap-4 rounded-xl bg-brand-primary p-5 text-brand-on shadow-sm transition-colors hover:bg-brand-strong focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-brand-primary sm:p-6"
      >
        <span className="flex size-14 shrink-0 items-center justify-center rounded-lg bg-brand-on/15">
          <ScanIcon className="size-6" />
        </span>
        <span className="min-w-0 flex-1">
          <span className="block text-title font-bold">{t("scan.title")}</span>
          <span className="block text-sm opacity-90">
            {t("home.scan_body")}
          </span>
        </span>
        <ArrowRightIcon className="size-5 shrink-0 transition-transform group-hover:translate-x-0.5" />
      </a>
      <ul className="grid gap-3 sm:grid-cols-2">
        {SECONDARY.map(({ path, Icon, title }) => (
          <li key={path}>
            <a
              href={`/${locale}/${path}`}
              className={cn(
                cardClass,
                "flex min-h-14 items-center gap-3 px-4 py-3 text-md font-semibold text-text-primary transition-colors hover:border-brand-primary",
              )}
            >
              <span className="flex size-9 shrink-0 items-center justify-center rounded-md bg-brand-soft text-brand-primary">
                <Icon className="size-5" />
              </span>
              {t(title)}
            </a>
          </li>
        ))}
      </ul>
    </section>
  );
}

/** Log food, Add family member, Compare, Log weight. */
function QuickActions() {
  const t = useTranslations();
  const locale = useLocale();
  return (
    <nav aria-labelledby="quick-title" data-testid="home-quick">
      <h2 id="quick-title" className="sr-only">
        {t("home.quick_title")}
      </h2>
      <ul className="grid grid-cols-4 gap-2">
        {QUICK.map(({ key, path, Icon }) => (
          <li key={key}>
            <a
              href={`/${locale}/${path}`}
              className="flex min-h-11 flex-col items-center gap-1.5 rounded-lg px-1 py-2 text-center text-sm font-medium text-text-primary transition-colors hover:bg-surface-muted"
            >
              <span className="flex size-11 items-center justify-center rounded-full bg-surface-default text-brand-primary shadow-sm ring-1 ring-border-default">
                <Icon className="size-5" />
              </span>
              <span className="leading-tight">{t(`home.quick.${key}`)}</span>
            </a>
          </li>
        ))}
      </ul>
    </nav>
  );
}

/** Placeholders shaped like Home while the family loads; the title stays. */
function HomeSkeleton() {
  const t = useTranslations();
  return (
    <div className="space-y-6" data-testid="home-loading">
      <p role="status" className="sr-only">
        {t("common.loading")}
      </p>
      <div className="flex flex-wrap gap-2">
        <Skeleton className="h-11 w-24 rounded-full" />
        <Skeleton className="h-11 w-20 rounded-full" />
        <Skeleton className="h-11 w-20 rounded-full" />
      </div>
      <Skeleton className="h-24 w-full rounded-xl" />
      <div className="grid gap-3 sm:grid-cols-2">
        <Skeleton className="h-14 w-full rounded-lg" />
        <Skeleton className="h-14 w-full rounded-lg" />
      </div>
      {[0, 1].map((i) => (
        <div key={i} className={cn(cardClass, "space-y-3 p-4 sm:p-5")}>
          <Skeleton className="h-5 w-2/5" />
          <Skeleton className="h-4 w-full" />
          <Skeleton className="h-4 w-3/4" />
        </div>
      ))}
    </div>
  );
}

/**
 * Home in the account's focused mode (Plan 9, decision 7): the greeting
 * (the account holder's member name, else a plain "Hello"; never the email),
 * who we check for and the focus, the scan panel and quick actions (the same
 * in every mode), then the mode's cards from layouts.json, with the allergy
 * card first whenever any member has an allergen (P9-R7). Cards render API
 * values only.
 */
export function HomeView() {
  const t = useTranslations();
  const locale = useLocale();
  const members = useMembers();
  const primary = members.data?.find((m) => m.is_primary);
  const greeting = primary?.name
    ? t("home.welcome", { name: primary.name })
    : t("home.welcome_no_name");

  let body: ReactNode;
  if (members.isPending) {
    body = <HomeSkeleton />;
  } else if (members.isError) {
    body = (
      <ErrorState
        message={t(errorKey(t, members.error))}
        onRetry={() => members.refetch()}
        retrying={members.isFetching}
      />
    );
  } else {
    body = (
      <Fragment>
        <div className="space-y-1">
          <FamilyChips members={members.data} />
          <FocusLine />
        </div>
        <ScanActions />
        <QuickActions />
        <Cards />
        <DisclaimerFooter />
      </Fragment>
    );
  }

  return (
    <main className={pageClass}>
      <header className="space-y-3">
        <div className="flex flex-wrap items-start justify-between gap-3">
          <div className="min-w-0 space-y-1">
            <h1 className="text-2xl leading-tight font-bold text-text-primary">
              {greeting}
            </h1>
            <p className="text-md text-text-secondary">{t("home.subtitle")}</p>
          </div>
          <MoreButton locale={locale} />
        </div>
        <ModeSwitcher />
      </header>
      {body}
    </main>
  );
}
