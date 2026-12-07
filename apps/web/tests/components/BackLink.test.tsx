import en from "@smartnutri/i18n/messages/en.json";
import { cleanup, render, screen } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { NextIntlClientProvider } from "next-intl";
import { afterEach, beforeEach, describe, expect, it, vi } from "vitest";
import { BackLink } from "@/components/BackLink";

const router = vi.hoisted(() => ({ back: vi.fn(), push: vi.fn() }));
vi.mock("next/navigation", () => ({ useRouter: () => router }));

function show() {
  render(
    <NextIntlClientProvider locale="en" messages={en}>
      <BackLink fallback="/diary" />
    </NextIntlClientProvider>,
  );
}

function referrer(value: string) {
  Object.defineProperty(document, "referrer", {
    value,
    configurable: true,
  });
}

beforeEach(() => {
  router.back.mockReset();
  router.push.mockReset();
});
afterEach(() => {
  cleanup();
  referrer("");
});

describe("BackLink", () => {
  it("is a link to the fallback with a 44px target", () => {
    show();
    const a = screen.getByRole("link", { name: en.common.back });
    expect(a.getAttribute("href")).toBe("/en/diary");
    expect(a.className).toContain("min-h-11");
  });

  it("goes back when the previous page is on this site", async () => {
    referrer(`${window.location.origin}/en/home`);
    window.history.pushState(null, "", "/en/diary/meals");
    show();
    await userEvent.click(screen.getByRole("link", { name: en.common.back }));
    expect(router.back).toHaveBeenCalledTimes(1);
    expect(router.push).not.toHaveBeenCalled();
  });

  it("goes to the fallback when there is nothing of ours to go back to", async () => {
    referrer("https://elsewhere.example/");
    show();
    await userEvent.click(screen.getByRole("link", { name: en.common.back }));
    expect(router.push).toHaveBeenCalledWith("/en/diary");
    expect(router.back).not.toHaveBeenCalled();
  });
});
