import { useTranslations } from "next-intl";
import { LegalLinks } from "./LegalLinks";

/**
 * Public footer (Forest palette, full-bleed): wordmark, tagline and links.
 * Each page shows its own disclaimer above it.
 */
export function SiteFooter({ locale }: { locale: string }) {
  const t = useTranslations();
  return (
    <footer className="forest-chrome lp-footer border-t border-lp-line bg-lp-page text-lp-ink">
      <div className="grid gap-8 px-[clamp(1rem,4.5vw,5.5rem)] py-12 md:grid-cols-[1fr_auto] md:items-end">
        <div className="space-y-3">
          <a
            href={`/${locale}`}
            className="lp-wordmark inline-flex min-h-11 items-center gap-2.5 font-display text-xl font-extrabold tracking-[-0.03em]"
          >
            <span aria-hidden="true" className="lp-mark">
              <i />
              <i />
              <i />
              <i />
              <i />
            </span>
            <span>{t("app.name")}</span>
          </a>
          <p className="max-w-md text-md text-lp-muted">
            {t("footer.tagline")}
          </p>
        </div>
        <div className="space-y-3 md:justify-self-end">
          <nav aria-label={t("app.name")}>
            <ul className="flex flex-wrap gap-x-5 text-sm">
              <li>
                <a
                  href={`/${locale}`}
                  className="inline-flex min-h-11 items-center text-text-secondary underline-offset-4 hover:text-text-primary hover:underline"
                >
                  {t("nav.home")}
                </a>
              </li>
              <li>
                <a
                  href={`/${locale}/sign-in`}
                  className="inline-flex min-h-11 items-center text-text-secondary underline-offset-4 hover:text-text-primary hover:underline"
                >
                  {t("auth.title")}
                </a>
              </li>
            </ul>
          </nav>
          <nav aria-label={t("footer.links_label")}>
            <LegalLinks locale={locale} />
          </nav>
        </div>
      </div>
    </footer>
  );
}
