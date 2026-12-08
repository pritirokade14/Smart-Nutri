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

test("the NessBid packs load in the kitchen section, credited, with no verdict near them", async ({
  page,
}) => {
  const problems = watch(page);
  await page.goto("/en#kitchen");
  const section = page.locator("#kitchen");
  const packs = section.locator('img[src*="nessbid"]');
  await expect(packs).toHaveCount(
    Object.keys(en.landing.kitchen.pack_alt).length,
  );
  for (const img of await packs.all()) {
    await img.scrollIntoViewIfNeeded();
    await expect
      .poll(() => img.evaluate((el) => (el as HTMLImageElement).naturalWidth))
      .toBeGreaterThan(0);
  }
  await expect(section.getByTestId("nessbid-credit")).toHaveText(
    en.landing.kitchen.credit,
  );
  await expect(
    section.locator(
      "[data-verdict], [data-claim-verdict], [data-testid='lp-status']",
    ),
  ).toHaveCount(0);
  // Nor in the sections just before and after it.
  const neighbours = await section.evaluate((el) => {
    // A pinned section (GSAP ScrollTrigger) is wrapped in a div.pin-spacer once the
    // motion script runs, so look through that wrapper to the section itself.
    const unwrap = (n: Element | null) =>
      n?.classList.contains("pin-spacer") ? n.firstElementChild : n;
    const count = (raw: Element | null) => {
      const n = unwrap(raw);
      return n
        ? {
            tag: n.tagName,
            judged: n.matches("[data-verdict], [data-claim-verdict]")
              ? 1
              : n.querySelectorAll("[data-verdict], [data-claim-verdict]")
                  .length,
          }
        : null;
    };
    return [count(el.previousElementSibling), count(el.nextElementSibling)];
  });
  expect(neighbours.map((n) => n?.tag)).toEqual(["SECTION", "SECTION"]);
  expect(neighbours.map((n) => n?.judged)).toEqual([0, 0]);
  // Nowhere else on the page.
  await expect(page.locator('img[src*="nessbid"]')).toHaveCount(
    await packs.count(),
  );
  expect(problems).toEqual([]);
});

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

test.describe("dark OS setting", () => {
  test.use({ colorScheme: "dark" });

  test("the landing page keeps the light verdict colours, and verdict text has at least 4.5:1 contrast", async ({
    page,
  }) => {
    const problems = watch(page);
    await page.goto("/en");
    await expect(page.locator(".lp")).toBeAttached();
    const okInDark = await page.evaluate(() =>
      getComputedStyle(document.documentElement)
        .getPropertyValue("--color-verdict-ok")
        .trim(),
    );
    expect(okInDark).not.toBe("");

    // Every text drawn in a verdict colour, against what is behind it
    // (backgrounds composited up to the first opaque one).
    const results = await page.evaluate(() => {
      type Rgba = [number, number, number, number];
      type Rgb = [number, number, number];
      const rgba = (s: string): Rgba => {
        const n = s.match(/[\d.]+/g)?.map(Number) ?? [0, 0, 0, 0];
        const k = s.startsWith("color(") ? 255 : 1;
        return [(n[0] ?? 0) * k, (n[1] ?? 0) * k, (n[2] ?? 0) * k, n[3] ?? 1];
      };
      const over = (top: Rgba, under: Rgb): Rgb => [
        top[0] * top[3] + under[0] * (1 - top[3]),
        top[1] * top[3] + under[1] * (1 - top[3]),
        top[2] * top[3] + under[2] * (1 - top[3]),
      ];
      const backdrop = (el: Element): Rgb => {
        const layers: Rgba[] = [];
        for (let e: Element | null = el; e; e = e.parentElement) {
          const c = rgba(getComputedStyle(e).backgroundColor);
          if (c[3] > 0) layers.push(c);
          if (c[3] >= 1) break;
        }
        let base: Rgb = [255, 255, 255];
        for (const l of layers.reverse()) base = over(l, base);
        return base;
      };
      const lum = ([r, g, b]: Rgb) => {
        const f = (v: number) => {
          const s = v / 255;
          return s <= 0.03928 ? s / 12.92 : ((s + 0.055) / 1.055) ** 2.4;
        };
        return 0.2126 * f(r) + 0.7152 * f(g) + 0.0722 * f(b);
      };
      const out: { verdict: string; text: string; ratio: number }[] = [];
      for (const el of document.querySelectorAll(".lp [data-verdict]")) {
        const ownText = [...el.childNodes].some(
          (n) => n.nodeType === Node.TEXT_NODE && n.textContent?.trim(),
        );
        const textEl = ownText ? el : el.querySelector("span:last-child");
        const text = textEl?.textContent?.trim();
        if (!textEl || !text) continue;
        // Only text drawn in the verdict colour.
        const probe = document.createElement("span");
        probe.style.color = "var(--verdict-color)";
        el.append(probe);
        const verdictColour = getComputedStyle(probe).color;
        probe.remove();
        const fg = getComputedStyle(textEl).color;
        if (fg !== verdictColour) continue;
        const bg = backdrop(textEl);
        const [a, b] = [lum(over(rgba(fg), bg)), lum(bg)].sort((x, y) => y - x);
        out.push({
          verdict: el.getAttribute("data-verdict") ?? "",
          text,
          ratio: ((a ?? 0) + 0.05) / ((b ?? 0) + 0.05),
        });
      }
      return out;
    });
    expect(results.length).toBeGreaterThan(5);
    for (const r of results) {
      expect(
        r.ratio,
        `${r.verdict} "${r.text}" contrast ${r.ratio.toFixed(2)}`,
      ).toBeGreaterThanOrEqual(4.5);
    }

    // The same verdict green as with a light OS setting.
    await page.emulateMedia({ colorScheme: "light" });
    await page.reload();
    const okInLight = await page.evaluate(() =>
      getComputedStyle(document.documentElement)
        .getPropertyValue("--color-verdict-ok")
        .trim(),
    );
    expect(okInDark).toBe(okInLight);
    expect(problems).toEqual([]);
  });
});
