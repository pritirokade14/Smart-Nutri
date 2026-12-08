import { useTranslations } from "next-intl";
import { setRequestLocale } from "next-intl/server";
import { type ReactNode, use } from "react";
import { LanguageSwitcher } from "@/components/shell/LanguageSwitcher";
import { pageClass } from "@/components/shell/page";
import { SignOutButton } from "@/components/shell/SignOutButton";
import { Card } from "@/components/ui/Card";
import { ArrowRightIcon } from "@/components/ui/icons";
import { SectionHeader } from "@/components/ui/SectionHeader";
import { DeleteAccount } from "@/features/account/components/DeleteAccount";
import { ConsentSettings } from "@/features/members/components/ConsentSettings";
import { ActiveMoreList } from "@/features/modes/components/MoreMenu";
import { ProfileFocus } from "@/features/user-types/components/ProfileFocus";

function GroupLabel({ id, children }: { id: string; children: ReactNode }) {
  return (
    <p
      id={id}
      className="border-b border-border-default pb-1 text-sm font-semibold tracking-wide text-text-secondary uppercase"
    >
      {children}
    </p>
  );
}

/** A settings row that opens a page: the label, and a chevron at the end. */
function ChevronRow({
  href,
  testId,
  children,
}: {
  href: string;
  testId: string;
  children: ReactNode;
}) {
  return (
    <a
      href={href}
      data-testid={testId}
      className="flex min-h-12 items-center justify-between gap-3 px-4 text-md font-medium text-text-primary hover:bg-surface-muted focus-visible:outline-2 focus-visible:outline-offset-[-2px] focus-visible:outline-brand-primary"
    >
      {children}
      <ArrowRightIcon className="size-4 shrink-0 text-text-secondary" />
    </a>
  );
}

// Account settings (same tab on Android): language, every consent (with
// withdraw and re-consent), sign out, and Delete account. Reachable without
// terms (the consent gate exempts it), so a user can always withdraw or erase.
export default function ProfilePage({
  params,
}: {
  params: Promise<{ locale: string }>;
}) {
  const { locale } = use(params);
  setRequestLocale(locale);
  const t = useTranslations();
  return (
    <main className={pageClass}>
      <SectionHeader as="h1" title={t("profile.title")} />
      {/* More comes first (P9-R6): every destination not in the tab bar. */}
      <section className="space-y-3" aria-labelledby="more-title">
        <SectionHeader id="more-title" title={t("modes.more_title")} />
        <Card padded={false} className="p-2">
          <ActiveMoreList locale={locale} />
        </Card>
      </section>
      <section aria-labelledby="group-account" className="space-y-3">
        <GroupLabel id="group-account">{t("profile.group.account")}</GroupLabel>
        <Card>
          <SignOutButton />
        </Card>
      </section>
      <section aria-labelledby="group-preferences" className="space-y-6">
        <GroupLabel id="group-preferences">
          {t("profile.group.preferences")}
        </GroupLabel>
        <section className="space-y-3" aria-labelledby="language-title">
          <SectionHeader id="language-title" title={t("language.label")} />
          <Card className="space-y-3">
            <p className="text-md text-text-secondary">
              {t("settings.language_body")}
            </p>
            <LanguageSwitcher locale={locale} />
          </Card>
        </section>
        <ProfileFocus />
        <section className="space-y-3" aria-labelledby="diary-title">
          <SectionHeader id="diary-title" title={t("settings.diary.title")} />
          <Card padded={false} className="divide-y divide-border-default">
            <ChevronRow
              href={`/${locale}/profile/guide`}
              testId="profile-guide-link"
            >
              {t("targets.title")}
            </ChevronRow>
            <ChevronRow
              href={`/${locale}/diary?view=progress`}
              testId="profile-weight-link"
            >
              {t("weight.title")}
            </ChevronRow>
          </Card>
        </section>
      </section>
      <section aria-labelledby="group-privacy" className="space-y-3">
        <GroupLabel id="group-privacy">{t("profile.group.privacy")}</GroupLabel>
        <ConsentSettings />
      </section>
      <section aria-labelledby="group-danger" className="space-y-3">
        <GroupLabel id="group-danger">{t("profile.group.danger")}</GroupLabel>
        <DeleteAccount />
      </section>
    </main>
  );
}
