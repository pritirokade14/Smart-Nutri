"use client";

import { useTranslations } from "next-intl";
import { useCallback, useEffect, useRef, useState } from "react";
import { cn } from "@/lib/cn";
import type { DemoView } from "../data/content";
import type { DemoMember, DemoProduct } from "../data/fixtures";
import { demoBus } from "../lib/bus";
import { LandingImage, type PhotoName } from "./LandingImage";
import { ReasonRow, StatusPill } from "./StatusPill";

const PHOTO: Record<DemoProduct, PhotoName> = {
  sf_biscuit: "food-biscuit",
  namkeen: "food-namkeen",
  cola: "food-cola",
  curd: "food-curd",
};

/** Claim checks are about the pack, not a person: never the green tone. */
const CLAIM_TONE = {
  supported: undefined,
  contradicted: "caution",
  unverifiable: "unknown",
} as const;

/**
 * Section 3, "Try it yourself". Renders fixture verdicts that the server
 * already turned into text (data/content.ts); this component only chooses
 * which product and which cards are shown. It never computes a verdict.
 */
export function Demo({ view }: { view: DemoView }) {
  const t = useTranslations("landing.demo");
  const tc = useTranslations("common");
  const [index, setIndex] = useState(0);
  const [flipped, setFlipped] = useState<ReadonlySet<DemoMember>>(new Set());
  const [live, setLive] = useState("");
  const sectionRef = useRef<HTMLElement>(null);
  const inView = useRef(false);
  const swipe = useRef<{ x: number; y: number } | null>(null);
  const total = view.products.length;
  const product = view.products[index] ?? view.products[0];

  const go = useCallback(
    (direction: 1 | -1) => {
      const next = (index + direction + total) % total;
      const p = view.products[next];
      setIndex(next);
      demoBus.set(next, direction);
      if (p) {
        const summary = view.people
          .map((person) =>
            t("live_item", {
              person: person.label,
              status: p.verdicts[person.id].statusLabel,
            }),
          )
          .join(", ");
        setLive(t("live", { product: p.name, summary }));
      }
    },
    [index, t, total, view],
  );

  // Left and right arrow keys spin the products while the demo is on screen.
  useEffect(() => {
    const el = sectionRef.current;
    if (!el) return;
    const io = new IntersectionObserver(
      ([e]) => {
        inView.current = Boolean(e?.isIntersecting);
      },
      { threshold: 0.35 },
    );
    io.observe(el);
    const onKey = (e: KeyboardEvent) => {
      if (!inView.current || e.altKey || e.ctrlKey || e.metaKey) return;
      const target = e.target;
      if (
        target instanceof Element &&
        target.closest("input, textarea, select, [contenteditable]")
      )
        return;
      if (e.key === "ArrowRight") go(1);
      else if (e.key === "ArrowLeft") go(-1);
    };
    window.addEventListener("keydown", onKey);
    return () => {
      io.disconnect();
      window.removeEventListener("keydown", onKey);
    };
  }, [go]);

  const toggle = (id: DemoMember) =>
    setFlipped((s) => {
      const next = new Set(s);
      if (next.has(id)) next.delete(id);
      else next.add(id);
      return next;
    });

  if (!product) return null;

  return (
    <section
      ref={sectionRef}
      id="demo"
      data-lp-demo
      data-product={product.id}
      aria-labelledby="demo-title"
      className="lp-demo lp-px"
    >
      <div className="lp-demo-grid">
        <div className="lp-demo-stage">
          <div
            className="lp-demo-visual"
            data-cursor="scan"
            onPointerDown={(e) => {
              swipe.current = { x: e.clientX, y: e.clientY };
            }}
            onPointerUp={(e) => {
              const s = swipe.current;
              swipe.current = null;
              if (!s) return;
              const dx = e.clientX - s.x;
              if (Math.abs(dx) > 40 && Math.abs(dx) > Math.abs(e.clientY - s.y))
                go(dx < 0 ? 1 : -1);
            }}
            onPointerCancel={() => {
              swipe.current = null;
            }}
          >
            {view.products.map((p, i) => (
              <LandingImage
                key={p.id}
                name={PHOTO[p.id]}
                alt={i === index ? p.photoAlt : ""}
                sizes="(min-width: 1024px) 40vw, 90vw"
                className={cn("lp-demo-photo", i === index && "is-on")}
              />
            ))}
            <div data-lp-gl="demo" aria-hidden="true" className="lp-demo-gl" />
          </div>

          <div className="lp-demo-controls">
            <button
              type="button"
              onClick={() => go(-1)}
              aria-label={t("prev")}
              data-magnetic
              className="lp-arrow"
            >
              <span aria-hidden="true" className="lp-chevron lp-chevron-l" />
            </button>
            <div className="min-w-0 text-center">
              <p
                className="font-display text-2xl font-extrabold tracking-[-0.02em]"
                data-testid="demo-product"
              >
                {product.name}
              </p>
              <p className="text-sm text-lp-muted">
                {t("position", { current: index + 1, total })}
              </p>
            </div>
            <button
              type="button"
              onClick={() => go(1)}
              aria-label={t("next")}
              data-magnetic
              className="lp-arrow"
            >
              <span aria-hidden="true" className="lp-chevron" />
            </button>
          </div>
          <p className="lp-demo-hint">{t("hint")}</p>
        </div>

        <div className="lp-demo-panel">
          <div className="lp-demo-head">
            <h2 id="demo-title" className="lp-h2">
              {t("title")}
            </h2>
            <p className="mt-3 max-w-xl text-lg text-lp-muted">{t("body")}</p>
            <p className="lp-example-note" data-testid="demo-example-note">
              {t("example_note")}
            </p>
          </div>

          {product.claims.length > 0 ? (
            <ul className="mt-5 space-y-2">
              {product.claims.map((c) => {
                const tone = CLAIM_TONE[c.verdict];
                return (
                  <li key={c.claim} className="lp-claim-line">
                    <span className="font-semibold">
                      {t("on_front", { claim: c.label })}
                    </span>
                    <span
                      data-verdict={tone}
                      className={cn(
                        "font-semibold",
                        tone ? "text-(--verdict-color)" : "text-lp-ink",
                      )}
                    >
                      {c.verdictLabel}
                    </span>
                    {c.reason ? (
                      <span className="text-lp-muted">{c.reason}</span>
                    ) : null}
                  </li>
                );
              })}
            </ul>
          ) : null}

          <ul className="lp-people" data-testid="demo-people">
            {view.people.map((person) => {
              const v = product.verdicts[person.id];
              const open = flipped.has(person.id);
              const backId = `lp-why-${person.id}`;
              return (
                <li
                  key={person.id}
                  className={cn("lp-flip", open && "is-flipped")}
                  data-member={person.id}
                >
                  <button
                    type="button"
                    aria-pressed={open}
                    aria-controls={backId}
                    aria-label={t("live_item", {
                      person: person.label,
                      status: v.statusLabel,
                    })}
                    onClick={() => toggle(person.id)}
                    className="lp-flip-hit"
                  />
                  <div className="lp-flip-inner">
                    <div className="lp-flip-face lp-flip-front" aria-hidden>
                      <span className="block font-display text-lg font-bold leading-tight">
                        {person.label}
                      </span>
                      <span className="block text-sm text-lp-muted">
                        {person.detail}
                      </span>
                      <span className="mt-auto flex items-center justify-between gap-2 pt-3">
                        <StatusPill
                          key={`${product.id}-${v.status}`}
                          status={v.status}
                          label={v.statusLabel}
                          className="lp-pop"
                        />
                        <span className="text-sm font-semibold text-lp-ink">
                          {t("show_why")}
                        </span>
                      </span>
                    </div>
                    <div
                      id={backId}
                      className="lp-flip-face lp-flip-back"
                      aria-hidden={!open}
                      data-testid={`demo-why-${person.id}`}
                    >
                      <span className="flex items-center justify-between gap-2">
                        <span className="font-display font-bold">
                          {person.label}
                        </span>
                        <StatusPill status={v.status} label={v.statusLabel} />
                      </span>
                      <div className="lp-why-list">
                        {v.reasons.length > 0 ? (
                          <ul className="space-y-2">
                            {v.reasons.map((r, i) => (
                              <ReasonRow
                                // Reasons have no id; fixture order is stable.
                                // biome-ignore lint/suspicious/noArrayIndexKey: see above
                                key={`${i}-${r.code}`}
                                severity={r.severity}
                                text={r.text}
                              />
                            ))}
                          </ul>
                        ) : (
                          <p className="text-sm">{t("no_reasons")}</p>
                        )}
                      </div>
                      <span className="pt-2 text-sm font-semibold text-lp-ink">
                        {t("hide_why")}
                      </span>
                    </div>
                  </div>
                </li>
              );
            })}
          </ul>
          <p aria-live="polite" className="sr-only" data-testid="demo-live">
            {live}
          </p>
          <p className="lp-fine mt-4">{tc("disclaimer")}</p>
        </div>
      </div>
    </section>
  );
}
