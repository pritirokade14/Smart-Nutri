import en from "@smartnutri/i18n/messages/en.json";
import { act, cleanup, render, screen, within } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { createTranslator, NextIntlClientProvider } from "next-intl";
import { afterEach, beforeAll, describe, expect, it, vi } from "vitest";
import type { Translator } from "@/features/analysis/lib/reasons";
import { Demo } from "@/features/landing/components/Demo";
import { StatusPill } from "@/features/landing/components/StatusPill";
import { demoView } from "@/features/landing/data/content";
import { DEMO_MEMBERS, demoVerdicts } from "@/features/landing/data/fixtures";

const t = createTranslator({
  locale: "en",
  messages: en,
}) as unknown as Translator;
const view = demoView(t, "en");
const verdicts = demoVerdicts();

beforeAll(() => {
  // jsdom has no IntersectionObserver: report the demo as on screen.
  vi.stubGlobal(
    "IntersectionObserver",
    class {
      constructor(private cb: IntersectionObserverCallback) {}
      observe(el: Element) {
        this.cb(
          [{ isIntersecting: true, target: el } as IntersectionObserverEntry],
          this as unknown as IntersectionObserver,
        );
      }
      disconnect() {}
      unobserve() {}
    },
  );
});
afterEach(cleanup);

function show() {
  return render(
    <NextIntlClientProvider locale="en" messages={en}>
      <Demo view={view} />
    </NextIntlClientProvider>,
  );
}

const chip = (member: string) =>
  screen
    .getByTestId("demo-people")
    .querySelector<HTMLElement>(`[data-member="${member}"]`) as HTMLElement;

describe("landing demo", () => {
  it("is labelled as example products and shows the first product", () => {
    show();
    expect(screen.getByTestId("demo-example-note").textContent).toBe(
      en.landing.demo.example_note,
    );
    expect(screen.getByTestId("demo-product").textContent).toBe(
      en.landing.demo.product.sf_biscuit,
    );
    expect(screen.getByText(en.common.disclaimer)).toBeTruthy();
  });

  it("shows each person's fixture status, never a computed one", () => {
    show();
    for (const m of DEMO_MEMBERS) {
      const pill = within(chip(m)).getAllByTestId(
        "lp-status",
      )[0] as HTMLElement;
      expect(pill.getAttribute("data-verdict")).toBe(
        verdicts.sf_biscuit[m].status,
      );
    }
  });

  it("switching product changes the verdicts and announces them", async () => {
    const user = userEvent.setup();
    show();
    await user.click(
      screen.getByRole("button", { name: en.landing.demo.next }),
    );
    expect(screen.getByTestId("demo-product").textContent).toBe(
      en.landing.demo.product.namkeen,
    );
    const bp = within(chip("bp_parent")).getAllByTestId("lp-status")[0];
    expect(bp?.getAttribute("data-verdict")).toBe(
      verdicts.namkeen.bp_parent.status,
    );
    expect(verdicts.namkeen.bp_parent.status).toBe("avoid");
    expect(screen.getByTestId("demo-live").textContent).toContain(
      en.landing.demo.product.namkeen,
    );
  });

  it("arrow keys spin the products", async () => {
    show();
    await act(async () => {
      window.dispatchEvent(new KeyboardEvent("keydown", { key: "ArrowLeft" }));
    });
    expect(screen.getByTestId("demo-product").textContent).toBe(
      en.landing.demo.product.curd,
    );
  });

  it("tapping a person flips their card to the reasons (aria-pressed)", async () => {
    const user = userEvent.setup();
    show();
    const button = within(chip("diabetic_adult")).getByRole("button");
    expect(button.getAttribute("aria-pressed")).toBe("false");
    const back = screen.getByTestId("demo-why-diabetic_adult");
    expect(back.getAttribute("aria-hidden")).toBe("true");
    await user.click(button);
    expect(button.getAttribute("aria-pressed")).toBe("true");
    expect(back.getAttribute("aria-hidden")).toBe("false");
    // The same text the result page renders for the engine's reasons.
    const first = view.products[0]?.verdicts.diabetic_adult.reasons[0];
    expect(first?.code).toBe("misleading_sugar_claim");
    expect(within(back).getByText(first?.text as string)).toBeTruthy();
  });

  it("an OK with no reasons says no rule flagged anything", async () => {
    const user = userEvent.setup();
    show();
    // sf_biscuit for the peanut allergy: ok, no reasons (fixture).
    expect(verdicts.sf_biscuit.peanut_allergic.reasons).toEqual([]);
    await user.click(within(chip("peanut_allergic")).getByRole("button"));
    expect(
      within(screen.getByTestId("demo-why-peanut_allergic")).getByText(
        en.landing.demo.no_reasons,
      ),
    ).toBeTruthy();
  });
});

describe("StatusPill", () => {
  it("unknown and unexpected statuses render grey (unknown), never ok", () => {
    render(
      <>
        <StatusPill status="unknown" label="u" />
        <StatusPill status="surprise" label="s" />
      </>,
    );
    const pills = screen.getAllByTestId("lp-status");
    expect(pills.map((p) => p.getAttribute("data-verdict"))).toEqual([
      "unknown",
      "unknown",
    ]);
  });
});
