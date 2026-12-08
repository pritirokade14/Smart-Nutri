"use client";

import { useRouter } from "next/navigation";
import { useLocale, useTranslations } from "next-intl";
import { ArrowRightIcon } from "@/components/ui/icons";
import { cn } from "@/lib/cn";

/**
 * "Back" for a sub-page. Goes back in the browser history when the previous
 * page is part of this site; otherwise (a shared link, a fresh tab) it goes to
 * `fallback`, a path without the locale such as "/diary". It is a real link,
 * so it works without scripts and can be opened in a new tab.
 */
export function BackLink({
  fallback,
  className,
}: {
  /** Where to go when there is nothing of ours to go back to, e.g. "/diary". */
  fallback: string;
  className?: string;
}) {
  const t = useTranslations("common");
  const locale = useLocale();
  const router = useRouter();
  const href = `/${locale}${fallback === "/" ? "" : fallback}`;
  return (
    <a
      href={href}
      data-testid="back-link"
      onClick={(e) => {
        // Let modified clicks (new tab) behave as a normal link.
        if (e.metaKey || e.ctrlKey || e.shiftKey || e.button !== 0) return;
        e.preventDefault();
        let sameSite = false;
        try {
          sameSite =
            document.referrer !== "" &&
            new URL(document.referrer).origin === window.location.origin;
        } catch {
          sameSite = false;
        }
        if (sameSite && window.history.length > 1) router.back();
        else router.push(href);
      }}
      className={cn(
        "-ms-2 inline-flex min-h-11 items-center gap-1 rounded-full px-2 text-md font-semibold text-brand-primary hover:bg-surface-muted focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-brand-primary",
        className,
      )}
    >
      <ArrowRightIcon className="size-4 rotate-180" />
      {t("back")}
    </a>
  );
}
