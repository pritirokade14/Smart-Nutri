import {
  NextIntlClientProvider,
  useMessages,
  useTranslations,
} from "next-intl";
import { setRequestLocale } from "next-intl/server";
import { use } from "react";
import { pageClass } from "@/components/shell/page";
import { SectionHeader } from "@/components/ui/SectionHeader";
import { MembersList } from "@/features/members/components/MembersList";
import { membersMessages } from "@/i18n/client-messages";

// The Family tab: the account's members (the account holder first). Each
// row shows the member's diet, conditions and allergies, so the list gets
// the members catalogue (those labels).
export default function FamilyPage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = use(params);
  setRequestLocale(locale);
  const t = useTranslations();
  const messages = membersMessages(useMessages());
  return (
    <main className={pageClass}>
      <SectionHeader
        as="h1"
        title={t("members.title")}
        description={t("family.body")}
      />
      <NextIntlClientProvider locale={locale} messages={messages}>
        <MembersList />
      </NextIntlClientProvider>
    </main>
  );
}
