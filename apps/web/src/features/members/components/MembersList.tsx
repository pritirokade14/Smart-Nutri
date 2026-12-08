"use client";

import { useLocale, useTranslations } from "next-intl";
import { buttonClass } from "@/components/ui/Button";
import { cardClass } from "@/components/ui/Card";
import { chipClass } from "@/components/ui/Chip";
import { ErrorState } from "@/components/ui/ErrorState";
import { InfoIcon, PencilIcon, PlusIcon } from "@/components/ui/icons";
import { Skeleton } from "@/components/ui/Skeleton";
import { cn } from "@/lib/cn";
import type { MemberOut } from "../api/members";
import { useMembers } from "../hooks/useMembers";
import { isCanonicalAllergen } from "../lib/memberForm";
import { errorKey } from "./ConsentDialog";
import { MemberAvatar } from "./MemberAvatar";

/** Most members per account (the API's member_limit). */
export const MAX_MEMBERS = 10;

/** Placeholders shaped like member rows (avatar, name, a line of chips). */
function ListSkeleton() {
  const t = useTranslations();
  return (
    <div className="space-y-3" data-testid="members-loading">
      <p role="status" className="sr-only">
        {t("common.loading")}
      </p>
      {[0, 1].map((i) => (
        <div key={i} className={cn(cardClass, "flex items-center gap-4 p-4")}>
          <Skeleton className="size-11 shrink-0 rounded-full" />
          <div className="flex-1 space-y-2">
            <Skeleton className="h-4 w-1/3" />
            <Skeleton className="h-4 w-2/3" />
          </div>
        </div>
      ))}
    </div>
  );
}

/** One member: the whole row opens their profile to edit. */
function MemberRow({ m }: { m: MemberOut }) {
  const t = useTranslations();
  const locale = useLocale();
  const name = m.name === "" ? t("members.relation.self") : m.name;
  const allergen = (a: string) =>
    isCanonicalAllergen(a) ? t(`allergen.${a}`) : a;
  const meta = [
    m.is_primary ? null : t(`members.relation.${m.relation}`),
    m.birth_year == null
      ? null
      : t("members.born", { year: String(m.birth_year) }),
  ]
    .filter(Boolean)
    .join(" · ");
  // Keyed by source id, so React keys stay stable even if two labels match.
  const chips = [
    { key: `diet:${m.diet}`, label: t(`diet.${m.diet}`) },
    ...m.conditions.map((c) => ({
      key: `condition:${c}`,
      label: t(`condition.${c}`),
    })),
    ...m.allergens.map((a) => ({
      key: `allergen:${a}`,
      label: t("members.allergy_chip", { allergen: allergen(a) }),
    })),
  ];
  return (
    <li data-testid="member-row">
      <a
        href={`/${locale}/members/${m.id}`}
        className={cn(
          cardClass,
          "group flex items-start gap-4 p-4 transition-colors hover:border-brand-primary focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-brand-primary sm:p-5",
        )}
      >
        <MemberAvatar id={m.id} name={name} />
        <div className="min-w-0 flex-1 space-y-2">
          <div className="space-y-0.5">
            <p className="flex flex-wrap items-center gap-2 text-title font-semibold break-words text-text-primary">
              <span>{name}</span>
              {m.is_primary && m.name !== "" ? (
                <span className="rounded-full bg-surface-muted px-2 py-0.5 text-sm font-medium text-text-secondary">
                  {t("members.you_badge")}
                </span>
              ) : null}
            </p>
            {meta ? (
              <p className="text-sm text-text-secondary">{meta}</p>
            ) : null}
          </div>
          <ul className="flex flex-wrap gap-1.5" data-testid="member-chips">
            {chips.map((c) => (
              <li key={c.key} className={chipClass}>
                {c.label}
              </li>
            ))}
          </ul>
          {m.birth_year == null ? (
            <p
              data-testid="member-incomplete"
              className="flex items-start gap-1.5 text-sm text-text-secondary"
            >
              <InfoIcon className="mt-0.5 size-4 shrink-0" />
              {t("members.incomplete_birth_year")}
            </p>
          ) : null}
        </div>
        <span className="inline-flex min-h-11 shrink-0 items-center gap-1.5 text-sm font-semibold text-brand-primary group-hover:underline">
          <PencilIcon className="size-4" />
          {t("members.edit")}
        </span>
      </a>
    </li>
  );
}

/** The account's members: the account holder first, then the family. */
export function MembersList() {
  const t = useTranslations();
  const locale = useLocale();
  const members = useMembers();

  if (members.isPending) return <ListSkeleton />;
  if (members.isError)
    return (
      <ErrorState
        message={t(errorKey(t, members.error))}
        onRetry={() => members.refetch()}
        retrying={members.isFetching}
      />
    );

  const full = members.data.length >= MAX_MEMBERS;
  return (
    <div className="space-y-4">
      <ul className="space-y-3" data-testid="members-list">
        {members.data.map((m) => (
          <MemberRow key={m.id} m={m} />
        ))}
      </ul>
      {full ? (
        <p className="text-md text-text-secondary">
          {t("members.limit_reached")}
        </p>
      ) : (
        <a
          href={`/${locale}/members/new`}
          className={buttonClass({ size: "lg", block: true })}
        >
          <PlusIcon />
          {t("members.add")}
        </a>
      )}
    </div>
  );
}
