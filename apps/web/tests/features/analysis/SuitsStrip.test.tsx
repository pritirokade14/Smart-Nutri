import { cleanup, render, screen, within } from "@testing-library/react";
import { NextIntlClientProvider } from "next-intl";
import { afterEach, describe, expect, it } from "vitest";
import {
  memberCardId,
  SuitsStrip,
} from "@/features/analysis/components/SuitsStrip";
import { resultMessages } from "@/i18n/client-messages";
import {
  analyzeResponses,
  LOCALES,
  MESSAGES,
  type TestLocale,
  type VerdictOut,
} from "../../support/analyze-fixtures";

afterEach(cleanup);

function view(verdicts: VerdictOut[], locale: TestLocale = "en") {
  return render(
    <NextIntlClientProvider
      locale={locale}
      messages={resultMessages(MESSAGES[locale])}
    >
      <SuitsStrip verdicts={verdicts} />
    </NextIntlClientProvider>,
  );
}

describe("Who it suits strip (shared fixtures)", () => {
  it.each(analyzeResponses())(
    "$product: one chip per member, API order, exact status",
    ({ body }) => {
      view(body.verdicts);
      const chips = screen.getAllByTestId("suits-chip");
      expect(chips.map((c) => c.getAttribute("data-verdict"))).toEqual(
        body.verdicts.map((v) => v.status),
      );
      chips.forEach((chip, i) => {
        const v = body.verdicts[i] as VerdictOut;
        // Icon and label, never colour alone.
        expect(chip.querySelector("svg")).toBeTruthy();
        expect(
          within(chip).getByText(MESSAGES.en.status[v.status as "ok"]),
        ).toBeTruthy();
        expect(chip.getAttribute("href")).toBe(`#${memberCardId(v.member_id)}`);
      });
    },
  );

  it.each(LOCALES)("%s: heading and labels come from i18n", (locale) => {
    const body = analyzeResponses()[0]?.body;
    if (!body) throw new Error("no fixtures");
    view(body.verdicts, locale);
    expect(
      screen.getByRole("heading", {
        level: 2,
        name: MESSAGES[locale].result.who_it_suits,
      }),
    ).toBeTruthy();
  });

  it("an unexpected status renders as unknown grey, never ok", () => {
    const body = analyzeResponses()[0]?.body;
    const first = body?.verdicts[0];
    if (!first) throw new Error("no fixtures");
    view([{ ...first, status: "great" as VerdictOut["status"] }]);
    const chip = screen.getByTestId("suits-chip");
    expect(chip.getAttribute("data-verdict")).toBe("unknown");
    expect(chip.textContent).toContain(MESSAGES.en.status.unknown);
    expect(chip.className).not.toMatch(/verdict-ok|\bok\b/);
  });

  it("the account holder is 'You'; the chip is never animated", () => {
    const body = analyzeResponses()[0]?.body;
    const first = body?.verdicts[0];
    if (!first) throw new Error("no fixtures");
    view([{ ...first, is_primary: true, member_name: "Asha" }]);
    const chip = screen.getByTestId("suits-chip");
    expect(chip.textContent).toContain(MESSAGES.en.result.you);
    expect(chip.className).not.toMatch(/motion-/);
  });

  it("renders nothing without verdicts", () => {
    const { container } = view([]);
    expect(container.textContent).toBe("");
  });
});
