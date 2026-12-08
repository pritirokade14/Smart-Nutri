import { useTranslations } from "next-intl";
import { use } from "react";
import { PublicHeader } from "@/components/shell/PublicHeader";
import { SiteFooter } from "@/components/shell/SiteFooter";
import { SkipLink } from "@/components/shell/SiteHeader";
import { display } from "../../fonts";
import "../../forest.css";

// Public frame: header (logo, sections, language, sign in), the page,
// footer, in the "Forest" palette (globals.css .forest). Generic content
// only; nothing here reads a session or personal data.
export default function PublicLayout({
  children,
  params,
}: {
  children: React.ReactNode;
  params: Promise<{ locale: string }>;
}) {
  const { locale } = use(params);
  const t = useTranslations();
  return (
    <div className={`forest ${display.variable} flex min-h-dvh flex-col`}>
      <SkipLink label={t("common.skip_to_content")} />
      <PublicHeader locale={locale} />
      <div aria-hidden="true" className="lp-nav-spacer h-(--lp-nav-h)" />
      <div id="content" tabIndex={-1} className="flex-1 outline-none">
        {children}
      </div>
      <SiteFooter locale={locale} />
    </div>
  );
}
