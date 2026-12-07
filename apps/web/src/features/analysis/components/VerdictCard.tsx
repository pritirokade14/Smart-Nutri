"use client";

import { useTranslations } from "next-intl";
import { type ReactNode, useId, useState } from "react";
import { ReasonList } from "@/components/ui/ReasonList";
import { VerdictBadge } from "@/components/ui/VerdictBadge";
import { toneOf } from "@/components/ui/verdict-tone";
import {
  partitionReasons,
  type ReasonOut,
  type VerdictOut,
} from "../lib/reasons";
import { ReasonLine } from "./ReasonLine";

// Static class names (the CSP blocks style attributes): the card's place in
// the reveal sequence, 60ms apart, capped so the last card shows by ~300ms.
const MOTION_INDEX = [
  "[--motion-index:0]",
  "[--motion-index:1]",
  "[--motion-index:2]",
  "[--motion-index:3]",
] as const;

/**
 * One member's verdict, exactly as the API returned it. The colour comes from
 * CSS keyed on data-verdict (globals.css → --color-verdict-*, default unknown
 * grey), so the browser never picks or changes a verdict colour; the badge
 * also carries an icon and the status label, so it never relies on colour.
 *
 * Headline (Ruling P5-R24): "<status> for you" for the account holder,
 * otherwise "<status> for <name>". reasons[0], the engine's top reason, leads
 * the visible reasons; avoid, unknown and allergen_* reasons are always
 * visible (R22); only the remaining caution/ok reasons sit behind the toggle.
 *
 * Reveal (motion only, never the content): the card fades and rises 8px in
 * sequence (`index`) and the badge settles from 0.96; with reduced motion
 * nothing moves (globals.css).
 */
export function VerdictCard({
  verdict,
  footer,
  id,
  index = 0,
}: {
  verdict: VerdictOut;
  /** Actions for this member (I ate this, push-to-talk); never change the verdict. */
  footer?: ReactNode;
  /** Anchor for the "For each person" chips. */
  id?: string;
  /** Place in the reveal sequence (0 = first). */
  index?: number;
}) {
  const t = useTranslations();
  const listId = useId();
  const [open, setOpen] = useState(false);
  // Bare member name, untrimmed (same as Android); "You" only when empty.
  const name =
    verdict.member_name === "" ? t("result.you") : verdict.member_name;
  // An unexpected status string renders as unknown (grey), never ok.
  const status = toneOf(verdict.status);
  const statusLabel = t(`status.${status}`);
  const headline = verdict.is_primary
    ? t("verdict.for_you", { status: statusLabel })
    : t("verdict.for_member", { status: statusLabel, name });
  const { visible, collapsed } = partitionReasons(verdict.reasons);

  const items = (rs: ReasonOut[]) =>
    rs.map((r, i) => ({
      // Reasons have no id; API order is stable for one response.
      key: `${i}-${r.code}`,
      severity: r.severity,
      content: <ReasonLine reason={r} />,
    }));

  const motionIndex =
    MOTION_INDEX[Math.min(Math.max(index, 0), MOTION_INDEX.length - 1)];
  return (
    <article
      id={id}
      data-testid="verdict-card"
      data-status={status}
      data-verdict={status}
      className={`motion-rise ${motionIndex} scroll-mt-24 overflow-hidden rounded-lg border border-s-[6px] border-border-default border-s-(--verdict-color) bg-surface-default shadow-sm`}
    >
      <header className="flex flex-wrap items-center justify-between gap-3 border-b-2 border-(--verdict-color) bg-(--verdict-soft) px-4 py-4 sm:px-5">
        <h2 className="min-w-0 text-title font-bold break-words text-text-primary">
          {headline}
        </h2>
        <VerdictBadge
          status={status}
          size="lg"
          className={`motion-settle ${motionIndex}`}
        />
      </header>
      <div className="space-y-3 px-4 py-4 sm:px-5">
        {verdict.profile_set_up === false ? (
          <p
            data-testid="profile-note"
            className="rounded-md border border-dashed border-text-secondary px-3 py-2 text-sm text-text-secondary"
          >
            {t("verdict.profile_not_set_up")}
          </p>
        ) : null}
        {visible.length > 0 ? (
          <ReasonList items={items(visible)} testId="visible-reasons" />
        ) : null}
        {collapsed.length > 0 ? (
          <div className="space-y-2">
            <button
              type="button"
              aria-expanded={open}
              aria-controls={listId}
              onClick={() => setOpen((o) => !o)}
              className="min-h-11 cursor-pointer text-md font-semibold text-brand-primary underline-offset-4 hover:underline"
            >
              {open ? t("verdict.hide_reasons") : t("verdict.show_all_reasons")}
            </button>
            <ReasonList
              items={items(collapsed)}
              id={listId}
              hidden={!open}
              testId="collapsed-reasons"
            />
          </div>
        ) : null}
      </div>
      {footer ? (
        <footer className="flex flex-wrap items-center gap-2 border-t border-border-default px-4 py-3 sm:px-5">
          {footer}
        </footer>
      ) : null}
    </article>
  );
}
