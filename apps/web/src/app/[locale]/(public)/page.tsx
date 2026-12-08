import type { Metadata } from "next";
import { cookies } from "next/headers";
import { useLocale, useTranslations } from "next-intl";
import { getTranslations, setRequestLocale } from "next-intl/server";
import { use } from "react";
import type { Translator } from "@/features/analysis/lib/reasons";
import { Demo } from "@/features/landing/components/Demo";
import { Goals } from "@/features/landing/components/Goals";
import { Hero } from "@/features/landing/components/Hero";
import { Kitchen } from "@/features/landing/components/Kitchen";
import { LandingClient } from "@/features/landing/components/LandingClient";
import {
  Claims,
  Cta,
  IntroLoader,
  Portal,
  Steps,
  Trust,
} from "@/features/landing/components/Sections";
import { demoView, heroLabel } from "@/features/landing/data/content";
import { INTRO_COOKIE } from "@/features/landing/lib/intro";
import "@/features/landing/landing.css";
import { localeAlternates, metadataBase } from "@/lib/seo";

type Params = Promise<{ locale: string }>;

export async function generateMetadata({
  params,
}: {
  params: Params;
}): Promise<Metadata> {
  const { locale } = await params;
  const t = await getTranslations({ locale });
  return {
    metadataBase: metadataBase(),
    title: t("landing.meta_title"),
    description: t("landing.meta_description"),
    alternates: localeAlternates(locale, (l) => `/${l}`),
  };
}

// Landing v3 ("Forest"). Generic product information only: no session, no
// account, no personal data. The example verdicts are the shared test
// fixtures (packages/test-fixtures), rendered as the engine produced them.
// Server-rendered sections with client islands: the demo and the goal
// panels (interactive), and LandingClient, which lazy-loads the motion
// (GSAP, Lenis) and the 3D stage (three.js) after hydration.
export default function LandingPage({ params }: { params: Params }) {
  const { locale } = use(params);
  setRequestLocale(locale);
  const t = useTranslations() as unknown as Translator;
  const lang = useLocale();
  const intro = !use(cookies()).has(INTRO_COOKIE);
  const demo = demoView(t, lang);
  const label = heroLabel(t);
  return (
    <main className="lp" data-intro={intro ? "" : undefined}>
      {intro ? <IntroLoader /> : null}
      <Hero locale={locale} />
      <Demo view={demo} />
      <Steps />
      <Claims />
      <Goals />
      <Kitchen />
      <Portal />
      <Trust locale={locale} />
      <Cta locale={locale} />
      <LandingClient
        intro={intro}
        label={label}
        packs={demo.products.map((p) => ({
          id: p.id,
          name: p.packName,
          claim: p.packClaim,
        }))}
      />
    </main>
  );
}
