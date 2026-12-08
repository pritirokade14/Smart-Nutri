import { toneOf, VerdictIcon } from "@/components/ui/verdict-tone";
import { cn } from "@/lib/cn";

/**
 * A verdict status as the engine gave it: shape icon plus label, on the
 * shared verdict tokens via data-verdict (globals.css; default and unknown
 * are grey, never green). Hook-free so server and client islands share it;
 * the caller passes the already-translated status.* label.
 */
export function StatusPill({
  status,
  label,
  className,
}: {
  status: string;
  label: string;
  className?: string;
}) {
  const tone = toneOf(status);
  return (
    <span
      data-verdict={tone}
      data-testid="lp-status"
      className={cn(
        "inline-flex shrink-0 items-center gap-1.5 rounded-full border-[1.5px] border-(--verdict-color) bg-(--verdict-soft) px-3 py-1 text-sm font-bold whitespace-nowrap text-(--verdict-color)",
        className,
      )}
    >
      <VerdictIcon status={tone} className="size-4 shrink-0" />
      <span>{label}</span>
    </span>
  );
}

/** One reason line with its severity icon (unknown severity → grey). */
export function ReasonRow({
  severity,
  text,
  className,
}: {
  severity: string;
  text: string;
  className?: string;
}) {
  const tone = toneOf(severity);
  return (
    <li
      data-verdict={tone}
      className={cn("flex items-start gap-2 text-sm leading-snug", className)}
    >
      <span className="mt-0.5 text-(--verdict-color)">
        <VerdictIcon status={tone} className="size-4 shrink-0" />
      </span>
      <span className="min-w-0">{text}</span>
    </li>
  );
}
