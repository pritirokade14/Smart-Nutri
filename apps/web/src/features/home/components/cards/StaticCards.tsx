"use client";

import { useLocale, useTranslations } from "next-intl";
import { useId } from "react";
import { buttonClass } from "@/components/ui/Button";
import { DumbbellIcon, InfoIcon } from "@/components/ui/icons";
import type { HomeCard } from "@/features/modes/layouts";
import { CardShell } from "./CardShell";

const TIP_CARDS = [
  "protein_claims_tip",
  "claims_tip",
  "not_covered",
  "unknown_explainer",
] as const;
type TipCardKey = (typeof TIP_CARDS)[number];

export function isTipCard(card: HomeCard): card is TipCardKey {
  return (TIP_CARDS as readonly string[]).includes(card);
}

/**
 * Static copy (claims tips, "not covered yet", why unknown is not safe) as
 * one quiet row instead of a stack of cards. Each tip keeps its card id, in
 * the order layouts.json gives.
 */
export function TipRow({ cards }: { cards: readonly TipCardKey[] }) {
  const t = useTranslations("home");
  const titleId = useId();
  return (
    <section
      aria-labelledby={titleId}
      data-testid="home-tips"
      className="space-y-3 rounded-lg bg-surface-muted p-4 sm:p-5"
    >
      <h2
        id={titleId}
        className="flex items-center gap-2 text-sm font-semibold text-text-secondary"
      >
        <InfoIcon className="size-4 shrink-0" />
        {t("tips_title")}
      </h2>
      <ul
        className={
          cards.length > 1 ? "grid gap-3 sm:grid-cols-2" : "grid gap-3"
        }
      >
        {cards.map((card) => (
          <li key={card} data-testid={`home-card-${card}`}>
            <h3 className="text-md font-semibold text-text-primary">
              {t(`cards.${card}.title`)}
            </h3>
            <p className="text-sm text-text-secondary">
              {t(`cards.${card}.body`)}
            </p>
          </li>
        ))}
      </ul>
    </section>
  );
}

/** "Find higher-protein options": opens the Protein screen. */
export function ProteinSwapsCard() {
  const t = useTranslations("home.cards.protein_swaps");
  const locale = useLocale();
  return (
    <CardShell card="protein_swaps" title={t("title")}>
      <a
        href={`/${locale}/protein`}
        className={buttonClass({ variant: "secondary" })}
      >
        <DumbbellIcon className="size-5 shrink-0" />
        {t("cta")}
      </a>
    </CardShell>
  );
}
