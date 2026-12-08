"use client";

import { useTranslations } from "next-intl";
import { useState } from "react";
import { cn } from "@/lib/cn";
import { LandingImage, type PhotoName } from "./LandingImage";

// The six user types (Plan 9), in onboarding order. A type arranges the app;
// it never changes a verdict (ADR 0019), which the section body says.
const GOALS: { id: string; photo: PhotoName }[] = [
  { id: "health_condition", photo: "goal-condition" },
  { id: "family", photo: "goal-family" },
  { id: "weight_loss", photo: "goal-weight" },
  { id: "gym", photo: "goal-fitness" },
  { id: "allergy_diet", photo: "goal-allergy" },
  { id: "eat_better", photo: "goal-better" },
];

/** Section 6: expanding photo panels, one per goal. They stack on phones. */
export function Goals() {
  const t = useTranslations();
  const l = useTranslations("landing.goals");
  const [open, setOpen] = useState(0);
  return (
    <section
      id="goals"
      data-lp-goals
      aria-labelledby="goals-title"
      className="lp-goals lp-px"
    >
      <div className="lp-goals-head">
        <h2 id="goals-title" className="lp-h2 lp-h2-big">
          {l("title")}
        </h2>
        <p className="max-w-xl text-lg text-lp-muted">{l("body")}</p>
      </div>
      <ul className="lp-panels">
        {GOALS.map((g, i) => {
          const isOpen = open === i;
          return (
            <li key={g.id} className={cn("lp-panel", isOpen && "is-open")}>
              <button
                type="button"
                aria-expanded={isOpen}
                aria-controls={`lp-goal-${g.id}`}
                onClick={() => setOpen(i)}
                onFocus={() => setOpen(i)}
                onPointerEnter={(e) => {
                  if (e.pointerType === "mouse") setOpen(i);
                }}
                className="lp-panel-btn"
                data-cursor="scan"
              >
                <LandingImage
                  name={g.photo}
                  alt={l(`alt.${g.id}`)}
                  sizes="(min-width: 1024px) 40vw, 100vw"
                  className="lp-panel-img"
                />
                <span className="lp-panel-lbl">
                  <span className="lp-panel-title font-display">
                    {t(`user_types.tile.${g.id}.title`)}
                  </span>
                  <span id={`lp-goal-${g.id}`} className="lp-panel-text">
                    {l(`panel.${g.id}`)}
                  </span>
                </span>
              </button>
            </li>
          );
        })}
      </ul>
    </section>
  );
}
