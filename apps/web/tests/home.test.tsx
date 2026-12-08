import en from "@smartnutri/i18n/messages/en.json";
import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import { cleanup, render, screen, within } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { NextIntlClientProvider } from "next-intl";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { HomeView as HomePage } from "@/features/home/components/HomeView";
import type { MemberOut } from "@/features/members/api/members";
import { apiStub, envelope, json } from "./support/api-stub";

vi.mock("next/navigation", () => ({
  usePathname: () => "/en/home",
  useRouter: () => ({ push: vi.fn(), replace: vi.fn() }),
}));
vi.mock("@/lib/supabase/client", () => ({
  createSupabaseBrowserClient: () => ({
    auth: { getSession: async () => ({ data: { session: null } }) },
  }),
}));
// Other card calls (meals, user types) answer 404 here;
// tests/features/home/cards.test.tsx covers them.
const fetchMock = vi.hoisted(() => {
  const fn = vi.fn();
  globalThis.fetch = fn as unknown as typeof fetch;
  return fn;
});

const member = (over: Partial<MemberOut> = {}): MemberOut => ({
  id: "a0000000-0000-4000-8000-000000000001",
  name: "Asha",
  relation: "self",
  birth_year: 1990,
  sex: null,
  height_cm: null,
  weight_kg: null,
  body_fat_pct: null,
  diet: "veg",
  allergens: [],
  conditions: [],
  custom_alerts: [],
  goal: null,
  is_primary: true,
  ...over,
});

let api: ReturnType<typeof apiStub>;
afterEach(cleanup);
beforeEach(() => {
  fetchMock.mockReset();
  api = apiStub(fetchMock);
});

function view() {
  const client = new QueryClient({
    defaultOptions: { queries: { retry: false } },
  });
  return render(
    <QueryClientProvider client={client}>
      <NextIntlClientProvider locale="en" messages={en}>
        <HomePage />
      </NextIntlClientProvider>
    </QueryClientProvider>,
  );
}

describe("home", () => {
  it("loading: the title stays, with a status message and Home-shaped skeletons", async () => {
    let resolve: (r: Response) => void = () => {};
    const pending = new Promise<Response>((r) => (resolve = r));
    api.on("GET", "/v1/members", () => pending);
    view();
    expect(
      screen.getByRole("heading", { level: 1, name: en.home.welcome_no_name }),
    ).toBeTruthy();
    expect(screen.getByRole("status").textContent).toBe(en.common.loading);
    const loading = screen.getByTestId("home-loading");
    expect(within(loading).getAllByTestId("skeleton").length).toBeGreaterThan(
      4,
    );
    resolve(json(200, [member()]));
    expect(
      await screen.findByRole("heading", { level: 1, name: "Hello, Asha" }),
    ).toBeTruthy();
  });

  it("error: the mapped message and a retry that refetches", async () => {
    api.on("GET", "/v1/members", (_c, n) =>
      n === 1
        ? json(429, envelope("rate_limited"))
        : json(200, [member({ name: "Asha" })]),
    );
    view();
    expect((await screen.findByRole("alert")).textContent).toBe(
      en.error.rate_limited,
    );
    await userEvent.click(
      screen.getByRole("button", { name: en.common.retry }),
    );
    expect(
      await screen.findByRole("heading", { level: 1, name: "Hello, Asha" }),
    ).toBeTruthy();
  });

  it("greets the account holder by their member name, never the email", async () => {
    api
      .on("GET", "/v1/me", { display_name: null, email: "e2e@example.test" })
      .on("GET", "/v1/members", [member({ name: "" })]);
    view();
    expect(
      await screen.findByRole("heading", {
        level: 1,
        name: en.home.welcome_no_name,
      }),
    ).toBeTruthy();
    await screen.findByTestId("home-scan");
    expect(document.body.textContent).not.toContain("e2e@example.test");
  });

  it("data: one Scan panel, two smaller ways in, quick actions and the disclaimer", async () => {
    api.on("GET", "/v1/members", [member()]);
    view();
    const scan = await screen.findByTestId("home-scan");
    const hrefs = [
      [en.scan.title, "/en/scan"],
      [en.label.title, "/en/scan/label"],
      [en.label.enter_manually, "/en/scan/manual"],
    ];
    for (const [name, href] of hrefs) {
      expect(
        within(scan)
          .getByRole("link", { name: new RegExp(name as string) })
          .getAttribute("href"),
      ).toBe(href);
    }
    const quick = screen.getByRole("navigation", {
      name: en.home.quick_title,
    });
    expect(
      within(quick)
        .getAllByRole("link")
        .map((l) => [l.textContent, l.getAttribute("href")]),
    ).toEqual([
      [en.home.quick.log_food, "/en/diary"],
      [en.home.quick.add_member, "/en/members/new"],
      [en.home.quick.compare, "/en/compare"],
      [en.home.quick.log_weight, "/en/diary?view=progress"],
    ]);
    expect(screen.getByText(en.common.disclaimer)).toBeTruthy();
  });

  it("shows who we check for (linking to Family) and the focus with Change", async () => {
    api.on("GET", "/v1/members", [
      member(),
      member({
        id: "b0000000-0000-4000-8000-000000000002",
        name: "Papa",
        relation: "parent",
        is_primary: false,
      }),
    ]);
    view();
    const chips = await screen.findByTestId("home-family-chips");
    const links = within(chips).getAllByRole("link");
    expect(links.map((l) => l.textContent)).toEqual([
      "AAsha",
      "PPapa",
      en.home.add_member_short,
    ]);
    expect(links[0]?.getAttribute("href")).toBe("/en/family");
    expect(links[2]?.getAttribute("href")).toBe("/en/members/new");
    expect(links[2]?.getAttribute("aria-label")).toBe(en.members.add);
    // Avatars are tinted with brand/surface tokens, never a verdict colour.
    for (const a of within(chips).getAllByTestId("member-avatar"))
      expect(a.className).not.toMatch(/verdict/);
    expect(screen.getByTestId("home-focus").textContent).toBe(
      en.home.focus.replace("{mode}", en.modes.name.eat_better),
    );
    expect(
      screen
        .getByRole("link", { name: en.home.focus_change_label })
        .getAttribute("href"),
    ).toBe("/en/profile");
  });

  it("the More pill is for small screens only (the rail lists More on wide ones)", async () => {
    api.on("GET", "/v1/members", [member()]);
    view();
    await screen.findByTestId("home-scan");
    expect(
      screen.getByRole("button", { name: en.modes.more }).className,
    ).toContain("md:hidden");
  });
});
