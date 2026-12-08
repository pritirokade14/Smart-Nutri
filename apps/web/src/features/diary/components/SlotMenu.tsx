"use client";

import { useTranslations } from "next-intl";
import { useEffect, useRef, useState } from "react";

const ITEM =
  "flex min-h-11 w-full cursor-pointer items-center rounded-md px-3 text-left text-md hover:bg-surface-muted focus-visible:outline-2 focus-visible:outline-brand-primary";

/** The ⋯ menu of one meal: Copy this meal and Save as favourite meal. */
export function SlotMenu({
  onCopy,
  onSaveFavourite,
}: {
  onCopy: () => void;
  onSaveFavourite: () => void;
}) {
  const t = useTranslations();
  const [open, setOpen] = useState(false);
  const ref = useRef<HTMLDivElement>(null);

  useEffect(() => {
    if (!open) return;
    const away = (e: MouseEvent) => {
      if (ref.current && !ref.current.contains(e.target as Node))
        setOpen(false);
    };
    const esc = (e: KeyboardEvent) => {
      if (e.key === "Escape") setOpen(false);
    };
    document.addEventListener("mousedown", away);
    document.addEventListener("keydown", esc);
    return () => {
      document.removeEventListener("mousedown", away);
      document.removeEventListener("keydown", esc);
    };
  }, [open]);

  return (
    <div className="relative" ref={ref} data-testid="slot-menu">
      <button
        type="button"
        aria-haspopup="menu"
        aria-expanded={open}
        aria-label={t("diary.meal_menu")}
        onClick={() => setOpen((o) => !o)}
        className="inline-flex size-11 cursor-pointer items-center justify-center rounded-full text-text-primary hover:bg-surface-muted focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-brand-primary"
      >
        <svg
          viewBox="0 0 24 24"
          className="size-5"
          fill="currentColor"
          aria-hidden="true"
        >
          <circle cx="5" cy="12" r="1.8" />
          <circle cx="12" cy="12" r="1.8" />
          <circle cx="19" cy="12" r="1.8" />
        </svg>
      </button>
      {open ? (
        <div
          role="menu"
          className="absolute right-0 z-20 mt-1 w-64 space-y-1 rounded-lg border border-border-default bg-surface-default p-2 shadow-md"
        >
          <button
            type="button"
            role="menuitem"
            className={ITEM}
            onClick={() => {
              setOpen(false);
              onCopy();
            }}
          >
            {t("diary.copy_meal")}
          </button>
          <button
            type="button"
            role="menuitem"
            data-testid="save-meal-favourite"
            className={ITEM}
            onClick={() => {
              setOpen(false);
              onSaveFavourite();
            }}
          >
            {t("favourites.save_meal")}
          </button>
        </div>
      ) : null}
    </div>
  );
}
