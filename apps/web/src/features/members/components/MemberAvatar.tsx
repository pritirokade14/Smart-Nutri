import { cn } from "@/lib/cn";
import { initialOf } from "@/lib/initial";

// Brand and surface tints only (each has a dark-mode token): an avatar
// tells members apart and never carries a verdict colour. No solid green
// (brand) disc: next to a member's name it could read as an "ok" status.
const TINTS = [
  "bg-brand-soft text-brand-strong",
  "bg-surface-muted text-text-primary",
  "bg-text-primary text-text-inverse",
] as const;

/** A stable tint per member id (not per name, so a rename keeps it). */
export function tintOf(id: string): (typeof TINTS)[number] {
  let h = 0;
  for (const ch of id) h = (h * 31 + ch.charCodeAt(0)) >>> 0;
  return TINTS[h % TINTS.length] as (typeof TINTS)[number];
}

/** A round initial for a member. Decorative: the name is always beside it. */
export function MemberAvatar({
  id,
  name,
  size = "md",
  className,
}: {
  id: string;
  name: string;
  size?: "sm" | "md";
  className?: string;
}) {
  return (
    <span
      aria-hidden="true"
      data-testid="member-avatar"
      className={cn(
        "flex shrink-0 items-center justify-center rounded-full font-bold",
        size === "sm" ? "size-6 text-sm" : "size-11 text-lg",
        tintOf(id),
        className,
      )}
    >
      {initialOf(name)}
    </span>
  );
}
