import { QueryClient, QueryClientProvider } from "@tanstack/react-query";
import {
  cleanup,
  render,
  screen,
  waitFor,
  within,
} from "@testing-library/react";
import { NextIntlClientProvider } from "next-intl";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import {
  analyzeErrorView,
  shouldRetryAnalyze,
} from "@/features/analysis/api/useAnalyzeBarcode";
import { ResultView } from "@/features/analysis/components/ResultView";
import { resultMessages } from "@/i18n/client-messages";
import { ApiError } from "@/lib/api/errors";
import {
  type AnalyzeOut,
  analyzeResponse,
  MESSAGES,
  type TestLocale,
} from "../../support/analyze-fixtures";

const router = vi.hoisted(() => ({ push: vi.fn(), replace: vi.fn() }));
vi.mock("next/navigation", () => ({ useRouter: () => router }));
// The real getApi() and generated client, over a stubbed fetch.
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

const json = (status: number, body: unknown) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json" },
  });
const envelope = (code: string) => ({
  error: { code, message_key: `error.${code}`, details: {} },
});

let lastClient: QueryClient;

function view(
  barcode = "8901063201089",
  locale: TestLocale = "en",
  productId?: string,
) {
  const client = new QueryClient({
    defaultOptions: { queries: { retry: false } },
  });
  lastClient = client;
  return render(
    <QueryClientProvider client={client}>
      <NextIntlClientProvider
        locale={locale}
        messages={resultMessages(MESSAGES[locale])}
      >
        {productId ? (
          <ResultView productId={productId} />
        ) : (
          <ResultView barcode={barcode} />
        )}
      </NextIntlClientProvider>
    </QueryClientProvider>,
  );
}

const en = MESSAGES.en;

beforeEach(() => {
  fetchMock.mockReset();
  router.replace.mockReset();
});
afterEach(cleanup);

// The last analyze call (the page also asks for alternatives afterwards).
async function lastBody() {
  const req = fetchMock.mock.calls
    .map((c) => c[0] as Request)
    .filter((r) => new URL(r.url).pathname === "/v1/analyze")
    .at(-1) as Request;
  return { url: req.url, method: req.method, body: await req.clone().json() };
}

describe("ResultView success", () => {
  it("posts barcode + language and renders the product, grade, chips, cards and disclaimer", async () => {
    const body = analyzeResponse("sf_biscuit");
    fetchMock.mockResolvedValue(json(200, body));
    const { container } = view("8901063201089", "hi");
    await screen.findAllByTestId("verdict-card");
    expect(await lastBody()).toEqual({
      url: "http://127.0.0.1:8000/v1/analyze",
      method: "POST",
      body: { barcode: "8901063201089", language: "hi" },
    });
    expect(
      screen.getByRole("heading", { level: 1, name: "Sugar Free Biscuit" }),
    ).toBeTruthy();
    expect(
      screen.getByLabelText(MESSAGES.hi.result.grade.replace("{grade}", "D")),
    ).toBeTruthy();
    expect(screen.getByText(MESSAGES.hi.nutriscore.calculated_by)).toBeTruthy();
    expect(screen.getByText(MESSAGES.hi.high_in.sat_fat)).toBeTruthy();
    // One card per verdict, in API order, with the API status.
    const cards = screen.getAllByTestId("verdict-card");
    expect(cards.map((c) => c.getAttribute("data-status"))).toEqual(
      body.verdicts.map((v) => v.status),
    );
    // Once per result view, not per card.
    expect(screen.getAllByText(MESSAGES.hi.common.disclaimer).length).toBe(1);
    expect(screen.queryByText(MESSAGES.hi.attribution.off)).toBeNull();
    const again = screen.getByRole("link", {
      name: MESSAGES.hi.result.scan_another,
    });
    expect(again.getAttribute("href")).toBe("/hi/scan");
    expect(container.querySelector("[style]")).toBeNull();
  });

  it("shows the grade as a square letter tile, not a status pill, with the SmartNutri label", async () => {
    fetchMock.mockResolvedValue(json(200, analyzeResponse("sf_biscuit")));
    view();
    const tile = await screen.findByTestId("grade-tile");
    expect(tile.textContent).toBe("D");
    expect(tile.getAttribute("aria-label")).toBe("Nutri-Score D");
    expect(tile.className).toContain("h-12");
    expect(tile.className).toContain("w-12");
    expect(tile.className).not.toContain("verdict-badge");
    expect(screen.getByText(en.nutriscore.calculated_by)).toBeTruthy();
  });

  it("orders the sections: family cards, explanation, nutrition, claims", async () => {
    const body = structuredClone(analyzeResponse("sf_biscuit"));
    const first = body.verdicts[0];
    if (!first) throw new Error("no verdicts");
    body.explanation = {
      ...body.explanation,
      source: "llm",
      text: "member_1 may want to skip this.",
      tips: [],
      member_refs: { member_1: first.member_id },
    };
    fetchMock.mockResolvedValue(json(200, body));
    view();
    await screen.findAllByTestId("verdict-card");
    expect(
      screen.getByRole("heading", { level: 2, name: en.result.family_title }),
    ).toBeTruthy();
    const order = [
      ...document.querySelectorAll(
        '[data-testid="verdict-card"], [data-testid="explanation-card"], [data-testid="nutrition-table"], [data-testid="claims-section"], [data-testid="disclaimer"]',
      ),
    ].map((e) => e.getAttribute("data-testid"));
    expect(order.filter((x, i) => x !== order[i - 1])).toEqual([
      "verdict-card",
      "explanation-card",
      "nutrition-table",
      "claims-section",
      "disclaimer",
    ]);
    expect(
      screen.getByText(`${first.member_name} may want to skip this.`),
    ).toBeTruthy();
    // The disclaimer once per view, not per card or section.
    expect(screen.getAllByText(en.common.disclaimer)).toHaveLength(1);
  });

  it("shows no explanation card when the explanation is unavailable", async () => {
    fetchMock.mockResolvedValue(json(200, analyzeResponse("sf_biscuit")));
    view();
    await screen.findAllByTestId("verdict-card");
    expect(screen.queryByTestId("explanation-card")).toBeNull();
    expect(screen.getByTestId("claims-section")).toBeTruthy();
  });

  it("keeps no verdicts in the query cache once the view is gone (gcTime 0)", async () => {
    fetchMock.mockResolvedValue(json(200, analyzeResponse("sf_biscuit")));
    view();
    await screen.findAllByTestId("verdict-card");
    expect(
      lastClient.getQueryCache().findAll({ queryKey: ["analyze"] }),
    ).toHaveLength(1);
    cleanup();
    await waitFor(() =>
      expect(
        lastClient.getQueryCache().findAll({ queryKey: ["analyze"] }),
      ).toHaveLength(0),
    );
  });

  it("treats a grade outside A–E as no grade and hides unknown high_in codes", async () => {
    const body = structuredClone(analyzeResponse("sf_biscuit"));
    body.report = {
      ...body.report,
      nutriscore: { grade: "F" },
      high_in: ["salt", "mystery"],
    };
    fetchMock.mockResolvedValue(json(200, body));
    const { container } = view();
    expect(
      await screen.findByText(en.nutriscore.insufficient_data),
    ).toBeTruthy();
    expect(screen.queryByText(en.nutriscore.calculated_by)).toBeNull();
    expect(screen.queryByTestId("grade-tile")).toBeNull();
    expect(container.textContent).not.toContain("Nutri-Score F");
    expect(screen.getByText(en.high_in.salt)).toBeTruthy();
    expect(container.textContent).not.toContain("mystery");
  });

  it("shows the insufficient-data note when there is no grade", async () => {
    const body = structuredClone(analyzeResponse("oats"));
    body.report = {
      ...body.report,
      nutriscore: { grade: null, reason: "insufficient_data" },
    };
    fetchMock.mockResolvedValue(json(200, body));
    view();
    expect(
      await screen.findByText(en.nutriscore.insufficient_data),
    ).toBeTruthy();
    expect(screen.queryByText(/^Nutri-Score [A-E]$/)).toBeNull();
  });

  it("credits Open Food Facts only for an OFF product", async () => {
    const off: AnalyzeOut = structuredClone(analyzeResponse("sf_biscuit"));
    off.product = {
      ...off.product,
      attribution: "openfoodfacts",
      source: "openfoodfacts",
      barcode: "8901063201089",
      product_id: null,
    };
    fetchMock.mockResolvedValue(json(200, off));
    view();
    const link = await screen.findByRole("link", { name: en.attribution.off });
    expect(link.getAttribute("href")).toBe(
      "https://world.openfoodfacts.org/product/8901063201089",
    );
    expect(link.getAttribute("rel")).toContain("noopener");
    expect(screen.getByText(en.common.disclaimer)).toBeTruthy();
  });
});

describe("ResultView errors", () => {
  it("404 on result redirects to label page with barcode (F15)", async () => {
    fetchMock.mockResolvedValue(json(404, envelope("product_not_found")));
    view("8901063201089", "hi");
    const link = await screen.findByRole("link", {
      name: MESSAGES.hi.notfound.go_to_label,
    });
    expect(link.getAttribute("href")).toBe(
      "/hi/scan/label?barcode=8901063201089",
    );
    await waitFor(() =>
      expect(router.replace).toHaveBeenCalledWith(
        "/hi/scan/label?barcode=8901063201089",
      ),
    );
    expect(fetchMock).toHaveBeenCalledTimes(1);
    expect(screen.getByText(MESSAGES.hi.common.disclaimer)).toBeTruthy();
  });

  it("a saved product (product_id) is analysed by id; its 404 does not redirect", async () => {
    const id = "7d1d2f8a-1111-4c3b-9a0e-0123456789ab";
    fetchMock.mockResolvedValue(json(200, analyzeResponse("sf_biscuit")));
    view("", "en", id);
    await screen.findAllByTestId("verdict-card");
    expect(await lastBody()).toEqual({
      url: "http://127.0.0.1:8000/v1/analyze",
      method: "POST",
      body: { product_id: id, language: "en" },
    });
    cleanup();
    fetchMock.mockResolvedValue(json(404, envelope("product_not_found")));
    view("", "en", id);
    expect(await screen.findByText(en.scan.not_found)).toBeTruthy();
    expect(router.replace).not.toHaveBeenCalled();
  });

  it("an invalid product id never calls the API", async () => {
    view("", "en", "not-a-uuid");
    expect(await screen.findByText(en.error.invalid_product_ref)).toBeTruthy();
    expect(fetchMock).not.toHaveBeenCalled();
  });

  it("503 off_unavailable → retried once, then off-unavailable with retry", async () => {
    fetchMock.mockImplementation(async () =>
      json(503, envelope("off_unavailable")),
    );
    view();
    expect(
      await screen.findByText(en.scan.off_unavailable, undefined, {
        timeout: 4000,
      }),
    ).toBeTruthy();
    expect(fetchMock).toHaveBeenCalledTimes(2);
    expect(screen.getByRole("button", { name: en.scan.retry })).toBeTruthy();
  });

  it("422 invalid_barcode → invalid message and scan-another, no retry button", async () => {
    fetchMock.mockResolvedValue(json(422, envelope("invalid_barcode")));
    view();
    expect(await screen.findByText(en.error.invalid_barcode)).toBeTruthy();
    expect(screen.queryByRole("button", { name: en.scan.retry })).toBeNull();
    expect(
      screen.getByRole("link", { name: en.result.scan_another }),
    ).toBeTruthy();
  });

  it("links to the public How we score page", async () => {
    fetchMock.mockResolvedValue(json(422, envelope("invalid_barcode")));
    view();
    await screen.findByText(en.error.invalid_barcode);
    expect(
      screen
        .getByRole("link", { name: en.methodology.title })
        .getAttribute("href"),
    ).toBe("/en/how-we-score");
  });

  it("network failure → error.network", async () => {
    fetchMock.mockImplementation(async () => {
      throw new TypeError("Failed to fetch");
    });
    view();
    expect(await screen.findByText(en.error.network)).toBeTruthy();
  });

  it("an unknown error code → error.internal_error; a known one → error.<code>", async () => {
    fetchMock.mockResolvedValue(json(500, envelope("brand_new_failure")));
    view();
    expect(await screen.findByText(en.error.internal_error)).toBeTruthy();
    cleanup();
    fetchMock.mockResolvedValue(json(429, envelope("rate_limited")));
    view();
    expect(await screen.findByText(en.error.rate_limited)).toBeTruthy();
    expect(fetchMock).toHaveBeenCalledTimes(2);
  });

  it("an invalid barcode in the URL never calls the API", async () => {
    view("abc");
    expect(await screen.findByText(en.error.invalid_barcode)).toBeTruthy();
    expect(fetchMock).not.toHaveBeenCalled();
  });
});

describe("retry and error mapping", () => {
  it("retries only a 503, at most once", () => {
    expect(shouldRetryAnalyze(0, new ApiError("off_unavailable", 503))).toBe(
      true,
    );
    expect(shouldRetryAnalyze(1, new ApiError("off_unavailable", 503))).toBe(
      false,
    );
    for (const s of [400, 401, 404, 422, 429])
      expect(shouldRetryAnalyze(0, new ApiError("x", s))).toBe(false);
    expect(shouldRetryAnalyze(0, new ApiError("network"))).toBe(false);
    expect(shouldRetryAnalyze(0, new ApiError("internal_error", 500))).toBe(
      false,
    );
  });
  it("maps codes to states", () => {
    expect(analyzeErrorView(new ApiError("product_not_found", 404))).toEqual({
      kind: "not_found",
      messageKey: "scan.not_found",
    });
    expect(analyzeErrorView(new ApiError("off_unavailable", 503))).toEqual({
      kind: "unavailable",
      messageKey: "scan.off_unavailable",
    });
    expect(analyzeErrorView(new ApiError("invalid_barcode", 422))).toEqual({
      kind: "invalid",
      messageKey: "error.invalid_barcode",
    });
    expect(analyzeErrorView(new ApiError("network"))).toEqual({
      kind: "error",
      messageKey: "error.network",
    });
    expect(analyzeErrorView(new ApiError("rate_limited", 429))).toEqual({
      kind: "error",
      messageKey: "error.rate_limited",
    });
  });
});

describe("ResultView loading", () => {
  it("shows loading while the request is pending", async () => {
    fetchMock.mockReturnValue(new Promise(() => {}));
    view();
    expect(await screen.findByText(en.common.loading)).toBeTruthy();
    await waitFor(() => expect(fetchMock).toHaveBeenCalled());
  });

  it("keeps a page title and content-shaped placeholders, never a status", async () => {
    fetchMock.mockReturnValue(new Promise(() => {}));
    view();
    expect(
      await screen.findByRole("heading", {
        level: 1,
        name: en.result.loading_title,
      }),
    ).toBeTruthy();
    const loading = screen.getByTestId("result-loading");
    expect(loading.querySelectorAll('[data-testid="skeleton"]').length).toBe(
      15,
    );
    expect(loading.querySelector("[data-verdict]")).toBeNull();
  });
});

describe("ResultView layout", () => {
  it("shows the Who it suits strip under the product name, in API order", async () => {
    const body = analyzeResponse("sf_biscuit");
    fetchMock.mockResolvedValue(json(200, body));
    view();
    await screen.findAllByTestId("verdict-card");
    const hero = screen.getByTestId("result-hero");
    const chips = within(hero).getAllByTestId("suits-chip");
    expect(chips.map((c) => c.getAttribute("data-verdict"))).toEqual(
      body.verdicts.map((v) => v.status),
    );
    // Each chip jumps to its member's card.
    const cards = screen.getAllByTestId("verdict-card");
    chips.forEach((chip, i) => {
      expect(chip.getAttribute("href")).toBe(`#${cards[i]?.id}`);
    });
  });

  it("shows the initial-letter tile when the product has no photo", async () => {
    const body = structuredClone(analyzeResponse("sf_biscuit"));
    body.product.image_url = null;
    fetchMock.mockResolvedValue(json(200, body));
    view();
    await screen.findAllByTestId("verdict-card");
    expect(screen.getByTestId("product-initial").textContent).toBe("S");
  });

  it("puts I ate this inside each member card's footer", async () => {
    const body = analyzeResponse("sf_biscuit");
    fetchMock.mockResolvedValue(json(200, body));
    view();
    const cards = await screen.findAllByTestId("verdict-card");
    for (const card of cards) {
      const footer = card.querySelector("footer");
      expect(footer).toBeTruthy();
      expect(
        within(footer as HTMLElement).getByTestId("log-meal-cta"),
      ).toBeTruthy();
    }
  });

  it("cards rise in sequence and the badge settles; motion never changes the status", async () => {
    const body = analyzeResponse("sf_biscuit");
    fetchMock.mockResolvedValue(json(200, body));
    view();
    const cards = await screen.findAllByTestId("verdict-card");
    cards.forEach((card, i) => {
      expect(card.className).toContain("motion-rise");
      expect(card.className).toContain(`[--motion-index:${Math.min(i, 3)}]`);
      const badge = within(card).getByTestId("verdict-badge");
      expect(badge.className).toContain("motion-settle");
      expect(badge.getAttribute("data-verdict")).toBe(body.verdicts[i]?.status);
    });
  });

  it("puts the product facts in one panel (sticky on wide screens)", async () => {
    fetchMock.mockResolvedValue(json(200, analyzeResponse("sf_biscuit")));
    view();
    await screen.findAllByTestId("verdict-card");
    const panel = screen.getByRole("complementary", {
      name: en.result.facts_label,
    });
    expect(panel.className).toContain("lg:sticky");
    expect(within(panel).getByTestId("grade-tile")).toBeTruthy();
    expect(within(panel).getByTestId("nutrition-table")).toBeTruthy();
    expect(within(panel).getByTestId("claims-section")).toBeTruthy();
    expect(within(panel).queryByTestId("verdict-card")).toBeNull();
  });
});
