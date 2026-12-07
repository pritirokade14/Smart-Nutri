import { readFileSync } from "node:fs";
import { join } from "node:path";
import { expect, type Page, test } from "@playwright/test";
import type Messages from "@smartnutri/i18n/messages/en.json";

const load = (locale: string) =>
  JSON.parse(
    readFileSync(
      join(process.cwd(), `../../packages/i18n/messages/${locale}.json`),
      "utf8",
    ),
  ) as typeof Messages;
const en = load("en");
const hi = load("hi");
const mr = load("mr");

// Landing v3: the "Try it yourself" demo, the CSP, and every locale.

function watch(page: Page) {
  const problems: string[] = [];
  page.on("console", (m) => {
    if (m.type() === "error" || /content security policy/i.test(m.text()))
      problems.push(m.text());
  });
  page.on("pageerror", (e) => problems.push(e.message));
  return problems;
}

const demo = en.landing.demo;

test("the demo spins to the next product and shows a person's reasons", async ({
  page,
}) => {
  const problems = watch(page);
  await page.goto("/en#demo");
  const section = page.locator("#demo");
  await expect(section.getByTestId("demo-example-note")).toHaveText(
    demo.example_note,
  );
  await expect(section.getByTestId("demo-product")).toHaveText(
    demo.product.sf_biscuit,
  );
  const bp = section.locator('[data-member="bp_parent"]');
  await expect(bp.getByTestId("lp-status").first()).toHaveAttribute(
    "data-verdict",
    "caution",
  );

  await section.getByRole("button", { name: demo.next }).click();
  await expect(section.getByTestId("demo-product")).toHaveText(
    demo.product.namkeen,
  );
  // Fixture: namkeen for the blood-pressure parent is Avoid.
  await expect(bp.getByTestId("lp-status").first()).toHaveAttribute(
    "data-verdict",
    "avoid",
  );
  await expect(section.getByTestId("demo-live")).toContainText(
    demo.product.namkeen,
  );

  const chip = bp.getByRole("button");
  await expect(chip).toHaveAttribute("aria-pressed", "false");
  await chip.click();
  await expect(chip).toHaveAttribute("aria-pressed", "true");
  await expect(section.getByTestId("demo-why-bp_parent")).toHaveAttribute(
    "aria-hidden",
    "false",
  );
  await expect(section.getByText(en.common.disclaimer).first()).toBeVisible();
  expect(problems).toEqual([]);
});

test("unknown is never shown in green on the landing page", async ({
  page,
}) => {
  await page.goto("/en");
  const pills = page.locator(
    '[data-testid="lp-status"][data-verdict="unknown"]',
  );
  await expect(pills.first()).toBeAttached();
  const okColour = await page.evaluate(() => {
    const probe = document.createElement("span");
    probe.setAttribute("data-verdict", "ok");
    document.body.append(probe);
    const c = getComputedStyle(probe).getPropertyValue("--verdict-color");
    probe.remove();
    return c.trim();
  });
  for (const pill of await pills.all()) {
    const c = await pill.evaluate((el) =>
      getComputedStyle(el).getPropertyValue("--verdict-color").trim(),
    );
    expect(c).not.toBe(okColour);
  }
});

for (const [locale, messages] of [
  ["en", en],
  ["hi", hi],
  ["mr", mr],
] as const) {
  test(`${locale} landing renders, scrolls to the end, with no CSP violations or errors`, async ({
    page,
  }) => {
    const problems = watch(page);
    await page.setViewportSize({ width: 1440, height: 900 });
    await page.goto(`/${locale}`);
    await expect(
      page.getByRole("heading", {
        level: 1,
        name: messages.landing.hero.title,
      }),
    ).toBeVisible();
    await expect(page.locator("html")).toHaveAttribute("lang", locale);
    // Walk the whole page so every pinned section and island runs.
    const height = await page.evaluate(() => document.body.scrollHeight);
    for (let y = 0; y < height; y += 700) {
      await page.mouse.wheel(0, 700);
      await page.waitForTimeout(60);
    }
    await expect(
      page.getByRole("heading", { level: 2, name: messages.landing.cta.title }),
    ).toBeVisible();
    // No horizontal overflow in any language.
    const overflow = await page.evaluate(
      () => document.documentElement.scrollWidth - window.innerWidth,
    );
    expect(overflow).toBeLessThanOrEqual(0);
    expect(problems).toEqual([]);
  });
}

test("on a phone the demo still switches products", async ({ page }) => {
  const problems = watch(page);
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto("/en#demo");
  const section = page.locator("#demo");
  await section.getByRole("button", { name: demo.prev }).click();
  await expect(section.getByTestId("demo-product")).toHaveText(
    demo.product.curd,
  );
  const overflow = await page.evaluate(
    () => document.documentElement.scrollWidth - window.innerWidth,
  );
  expect(overflow).toBeLessThanOrEqual(0);
  expect(problems).toEqual([]);
});
