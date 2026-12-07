"use client";

import { useTranslations } from "next-intl";
import { toneOf, VerdictIcon } from "@/components/ui/verdict-tone";
import type { VerdictOut } from "../lib/reasons";

/** The id of a member's verdict card, so a chip can jump to it. */
export function memberCardId(memberId: string): string {
  return `member-${memberId}`;
}

/**
 * "For each person": one chip per member, in the order the API sent them, each
 * with the member's name, the status icon and the status label on that
 * status's token colour (never colour alone). The status is the API's,
 * guarded only so an unexpected value renders as unknown grey. A chip links
 * to the member's card. Shown at once, never animated, so an Avoid is never
 * delayed.
 */
export function SuitsStrip({ verdicts }: { verdicts: readonly VerdictOut[] }) {
  const t = useTranslations();
  if (verdicts.length === 0) return null;
  return (
    <section aria-labelledby="suits-title" className="space-y-2">
      <h2
        id="suits-title"
        className="text-sm font-semibold text-text-secondary"
      >
        {t("result.who_it_suits")}
      </h2>
      <ul className="flex flex-wrap gap-2" data-testid="suits-strip">
        {verdicts.map((v) => {
          const status = toneOf(v.status);
          const name =
            v.is_primary || v.member_name === ""
              ? t("result.you")
              : v.member_name;
          const label = t(`status.${status}`);
          return (
            <li key={v.member_id}>
              <a
                href={`#${memberCardId(v.member_id)}`}
                data-testid="suits-chip"
                data-verdict={status}
                aria-label={t("result.suits_jump", { name, status: label })}
                className="inline-flex min-h-11 items-center gap-2 rounded-full border-2 border-(--verdict-color) bg-(--verdict-soft) ps-2 pe-4 text-sm text-text-primary transition-colors hover:bg-surface-default focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-brand-primary"
              >
                <span className="flex size-6 shrink-0 items-center justify-center rounded-full bg-(--verdict-color) text-text-inverse">
                  <VerdictIcon status={status} className="size-4" />
                </span>
                <span className="max-w-40 truncate font-semibold" title={name}>{name}</span>
                <span className="font-medium">{label}</span>
              </a>
            </li>
          );
        })}
      </ul>
    </section>
  );
}
