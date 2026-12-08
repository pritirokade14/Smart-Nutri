import { getTranslations, setRequestLocale } from "next-intl/server";
import { BackLink } from "@/components/BackLink";
import { pageClass } from "@/components/shell/page";
import { SectionHeader } from "@/components/ui/SectionHeader";
import { CustomFoodForm } from "@/features/foods/components/CustomFoodForm";

// Personal data is fetched in the browser (the (app) layout is dynamic).
export default async function Page({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = await params;
  setRequestLocale(locale);
  const t = await getTranslations({ locale });
  return (
    <main className={pageClass}>
      <BackLink fallback="/diary/my-foods" />
      <SectionHeader as="h1" title={t("custom_food.title")} />
      <CustomFoodForm />
    </main>
  );
}
