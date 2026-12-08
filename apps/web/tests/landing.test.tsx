import messages from "@smartnutri/i18n/messages/en.json";
import { act, cleanup, render, screen, within } from "@testing-library/react";
import { NextIntlClientProvider } from "next-intl";
import { Suspense } from "react";
import { afterEach, beforeAll, describe, expect, it, vi } from "vitest";
import LandingPage, { generateMetadata } from "@/app/[locale]/(public)/page";

const cookie = vi.hoisted(() => ({ seen: false }));

vi.mock("next-intl/server", () => ({
  setRequestLocale: () => {},
  getTranslations: async () => (key: string) =>
    key
      .split(".")
      .reduce<unknown>((o, k) => (o as Record<string, unknown>)[k], messages),
}));
vi.mock("next/headers", () => ({
  cookies: async () => ({ has: () => cookie.seen }),
}));
// The motion and 3D islands load in the browser only.
vi.mock("@/features/landing/components/LandingClient", () => ({
  LandingClient: () => null,
}));

beforeAll(() => {
  vi.stubGlobal(
    "IntersectionObserver",
    class {
      observe() {}
      disconnect() {}
      unobserve() {}
    },
  );
});
afterEach(() => {
  cleanup();
  cookie.seen = false;
});

const l = messages.landing;

async function renderLanding() {
  await act(async () => {
    render(
      <NextIntlClientProvider locale="en" messages={messages}>
        <Suspense>
          <LandingPage params={Promise.resolve({ locale: "en" })} />
        </Suspense>
      </NextIntlClientProvider>,
    );
  });
  await screen.findByRole("heading", { level: 1 });
}

describe("landing v3", () => {
  it("hero states the value proposition and leads to sign-in and the demo", async () => {
    await renderLanding();
    expect(
      screen.getByRole("heading", { level: 1, name: l.hero.title }),
    ).toBeTruthy();
    expect(screen.getByText(l.hero.lead)).toBeTruthy();
    const starts = screen.getAllByRole("link", { name: l.hero.cta_start });
    expect(starts.length).toBeGreaterThanOrEqual(2);
    for (const a of starts) expect(a.getAttribute("href")).toBe("/en/sign-in");
    expect(
      screen.getByRole("link", { name: l.hero.cta_demo }).getAttribute("href"),
    ).toBe("#demo");
  });

  it("has every section, in order", async () => {
    await renderLanding();
    const ids = [...document.querySelectorAll("main section[id]")].map(
      (s) => s.id,
    );
    expect(ids).toEqual([
      "hero",
      "demo",
      "how",
      "claims",
      "goals",
      "kitchen",
      "trust",
      "cta",
    ]);
    expect(document.querySelector("[data-lp-portal]")).toBeTruthy();
  });

  it("shows the NessBid packs as photos only, credited, in the kitchen section alone", async () => {
    await renderLanding();
    const section = screen.getByRole("region", { name: l.kitchen.title });
    const packs = within(section).getAllByRole("img", { name: /NessBid/ });
    expect(packs).toHaveLength(Object.keys(l.kitchen.pack_alt).length);
    for (const img of packs) expect(img.getAttribute("src")).toMatch(/nessbid/);
    expect(within(section).getByTestId("nessbid-credit").textContent).toBe(
      l.kitchen.credit,
    );
    // Nothing that judges: no status, verdict, claim check or score.
    expect(section.querySelector("[data-verdict]")).toBeNull();
    expect(section.querySelector("[data-claim-verdict]")).toBeNull();
    expect(within(section).queryAllByTestId("lp-status")).toHaveLength(0);
    for (const s of Object.values(messages.status))
      expect(section.textContent).not.toContain(s);
    // And no NessBid image anywhere else on the page.
    const all = [...document.querySelectorAll("img")].filter((i) =>
      /nessbid/i.test(`${i.getAttribute("src")} ${i.getAttribute("alt")}`),
    );
    expect(all.every((i) => section.contains(i))).toBe(true);
  });

  it("hero answers are the fixture verdicts: Avoid, Caution, OK", async () => {
    await renderLanding();
    const card = document.querySelector("[data-lp-answer]") as HTMLElement;
    const pills = within(card).getAllByTestId("lp-status");
    expect(pills.map((p) => p.getAttribute("data-verdict"))).toEqual([
      "avoid",
      "caution",
      "ok",
    ]);
    expect(
      within(card).getByText(/Information, not medical advice/),
    ).toBeTruthy();
  });

  it("explains how it works in three ordered steps", async () => {
    await renderLanding();
    const section = screen.getByRole("region", { name: l.how.title });
    const steps = within(section).getAllByRole("listitem");
    expect(steps).toHaveLength(3);
    expect(
      within(steps[0] as HTMLElement).getByText(l.how.step1_title),
    ).toBeTruthy();
    expect(
      within(steps[1] as HTMLElement).getByText(l.how.step2_title),
    ).toBeTruthy();
    expect(
      within(steps[2] as HTMLElement).getByText(l.how.step3_title),
    ).toBeTruthy();
  });

  it("claims are the engine's checks on fixture packs, never green", async () => {
    await renderLanding();
    const cards = [...document.querySelectorAll("[data-claim-verdict]")];
    expect(cards.map((c) => c.getAttribute("data-claim-verdict"))).toEqual([
      "contradicted",
      "contradicted",
      "supported",
    ]);
    expect(document.querySelector("#claims [data-verdict='ok']")).toBeNull();
  });

  it("shows the trust message and the disclaimer", async () => {
    await renderLanding();
    expect(
      screen.getByRole("heading", {
        level: 2,
        name: `${l.trust.title_1}${l.trust.title_2}`,
      }),
    ).toBeTruthy();
    expect(screen.getByTestId("disclaimer").textContent).toContain(
      messages.common.disclaimer,
    );
  });

  it("never shows fixture member names or ids", async () => {
    await renderLanding();
    const html = document.body.innerHTML;
    expect(html).not.toMatch(/DiabeticAdult|BPParent|PeanutAllergic/);
    expect(html).not.toMatch(/03205f4c-4228|1e329317-586f/);
  });

  it("plays the intro loader once per session", async () => {
    await renderLanding();
    expect(screen.queryByTestId("lp-loader")).toBeTruthy();
    cleanup();
    cookie.seen = true;
    await renderLanding();
    expect(screen.queryByTestId("lp-loader")).toBeNull();
  });

  it("has SEO metadata with canonical and hreflang alternates", async () => {
    const meta = await generateMetadata({
      params: Promise.resolve({ locale: "en" }),
    });
    expect(meta.title).toBe(l.meta_title);
    expect(meta.description).toBe(l.meta_description);
    expect(meta.alternates?.canonical).toBe("/en");
    expect(meta.alternates?.languages).toEqual({
      en: "/en",
      hi: "/hi",
      mr: "/mr",
    });
  });
});
