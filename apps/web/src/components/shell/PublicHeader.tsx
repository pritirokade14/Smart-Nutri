import { useTranslations } from "next-intl";
import { LanguageSwitcher } from "./LanguageSwitcher";

/**
 * The public pages' top bar (Forest palette): wordmark, section links to the
 * landing page, language and sign in. Full-bleed and fixed; the public
 * layout adds a spacer of --lp-nav-h under it. The landing page turns it
 * deep green while its trust section is on screen (html[data-lp-deep]).
 */
export function PublicHeader({ locale }: { locale: string }) {
  const t = useTranslations();
  const home = `/${locale}`;
  const links = [
    { href: `${home}#demo`, label: t("landing.nav.demo") },
    { href: `${home}#how`, label: t("landing.nav.how") },
    { href: `${home}#goals`, label: t("landing.nav.goals") },
    { href: `${home}/how-we-score`, label: t("nav.how_we_score") },
  ];
  return (
    <header
      data-lp-header
      className="forest-chrome lp-header fixed inset-x-0 top-0 z-50 flex h-(--lp-nav-h) items-center justify-between gap-4 px-[clamp(1rem,4.5vw,5.5rem)] text-lp-ink"
    >
      <a
        href={home}
        data-magnetic
        className="lp-wordmark flex min-h-11 shrink-0 items-center gap-2.5 font-display text-lg font-extrabold tracking-[-0.03em] sm:text-xl"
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
      <nav
        aria-label={t("nav.label")}
        className="hidden items-center gap-8 text-[0.95rem] font-medium lg:flex"
      >
        {links.map((l) => (
          <a
            key={l.href}
            href={l.href}
            className="lp-navlink opacity-80 transition-opacity hover:opacity-100"
          >
            {l.label}
          </a>
        ))}
      </nav>
      <div className="flex items-center gap-2">
        <LanguageSwitcher locale={locale} className="lp-lang" />
        <a
          href={`${home}/sign-in`}
          data-magnetic
          className="lp-btn lp-btn-primary hidden min-h-11 px-5 text-sm sm:inline-flex"
        >
          <span>{t("auth.title")}</span>
        </a>
      </div>
    </header>
  );
}
