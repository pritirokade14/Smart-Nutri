import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { cleanup, render, screen, within } from "@testing-library/react";
import { NextIntlClientProvider } from "next-intl";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { MembersList } from "@/features/members/components/MembersList";
import { membersMessages } from "@/i18n/client-messages";
import { MESSAGES } from "../../support/analyze-fixtures";
import { apiStub } from "../../support/api-stub";

vi.mock("@/lib/supabase/client", () => ({
  createSupabaseBrowserClient: () => ({
    auth: { getSession: async () => ({ data: { session: null } }) },
  }),
}));
const fetchMock = vi.hoisted(() => {
  const fn = vi.fn();
  globalThis.fetch = fn as unknown as typeof fetch;
  return fn;
});
const en = MESSAGES.en;

const member = (over: Record<string, unknown>) => ({
  id: "a0000000-0000-4000-8000-000000000001",
  name: "",
  relation: "self",
  is_primary: true,
  birth_year: null,
  sex: null,
  height_cm: null,
  weight_kg: null,
  body_fat_pct: null,
  diet: "veg",
  allergens: [],
  conditions: [],
  custom_alerts: [],
  goal: null,
  ...over,
});

function show(members: unknown[]) {
  apiStub(fetchMock).on("GET", "/v1/members", members);
  render(
    <QueryClientProvider client={new QueryClient()}>
      <NextIntlClientProvider locale="en" messages={membersMessages(en)}>
        <MembersList />
      </NextIntlClientProvider>
    </QueryClientProvider>,
  );
}

beforeEach(() => {
  fetchMock.mockReset();
});
afterEach(cleanup);

describe("MembersList", () => {
  it("shows an unnamed account holder as You once", async () => {
    show([member({})]);
    const row = await screen.findByTestId("member-row");
    expect(within(row).getAllByText(en.members.you_badge)).toHaveLength(1);
  });

  it("a named account holder keeps the You badge", async () => {
    show([member({ name: "Asha" })]);
    const row = await screen.findByTestId("member-row");
    expect(within(row).getByText("Asha")).toBeTruthy();
    expect(within(row).getAllByText(en.members.you_badge)).toHaveLength(1);
  });

  it("shows diet, condition and allergy chips, and a tinted initial (never a verdict colour)", async () => {
    show([
      member({
        id: "b0000000-0000-4000-8000-000000000002",
        name: "Papa",
        relation: "parent",
        is_primary: false,
        birth_year: 1958,
        diet: "jain",
        conditions: ["diabetes"],
        allergens: ["peanut", "kiwi"],
      }),
    ]);
    const row = await screen.findByTestId("member-row");
    const chips = within(row).getByTestId("member-chips");
    expect(
      within(chips)
        .getAllByRole("listitem")
        .map((c) => c.textContent),
    ).toEqual([
      en.diet.jain,
      en.condition.diabetes,
      en.members.allergy_chip.replace("{allergen}", en.allergen.peanut),
      en.members.allergy_chip.replace("{allergen}", "kiwi"),
    ]);
    const avatar = within(row).getByTestId("member-avatar");
    expect(avatar.textContent).toBe("P");
    expect(avatar.getAttribute("aria-hidden")).toBe("true");
    expect(avatar.className).not.toMatch(/verdict/);
    expect(row.innerHTML).not.toMatch(/data-verdict|verdict-/);
    expect(within(row).queryByTestId("member-incomplete")).toBeNull();
  });

  it("the whole row opens the member's edit page", async () => {
    show([member({ name: "Asha" })]);
    const row = await screen.findByTestId("member-row");
    const links = within(row).getAllByRole("link");
    expect(links).toHaveLength(1);
    expect(links[0]?.getAttribute("href")).toBe(
      "/en/members/a0000000-0000-4000-8000-000000000001",
    );
  });

  it("asks for a year of birth when it is missing", async () => {
    show([member({ name: "Asha", birth_year: null })]);
    const row = await screen.findByTestId("member-row");
    expect(within(row).getByTestId("member-incomplete").textContent).toBe(
      en.members.incomplete_birth_year,
    );
  });

  it("loads with row-shaped placeholders", () => {
    show([member({})]);
    const loading = screen.getByTestId("members-loading");
    expect(within(loading).getByRole("status").textContent).toBe(
      en.common.loading,
    );
    expect(within(loading).getAllByTestId("skeleton").length).toBe(6);
  });
});
