"use client";

import { useEffect, useRef, useState } from "react";
import { cn } from "@/lib/cn";

// The CSP allows product photos only from Open Food Facts (img-src).
const OFF_IMAGE_PREFIX = "https://images.openfoodfacts.org/";

/** The first letter (grapheme) of the product name, for the fallback tile. */
export function initialOf(name: string): string {
  const text = name.trim();
  if (text === "") return "";
  const Segmenter = (
    Intl as typeof Intl & {
      Segmenter?: new (
        locale?: string,
        options?: { granularity: "grapheme" },
      ) => { segment(s: string): Iterable<{ segment: string }> };
    }
  ).Segmenter;
  const first = Segmenter
    ? (new Segmenter(undefined, { granularity: "grapheme" })
        .segment(text)
        [Symbol.iterator]()
        .next().value?.segment ?? "")
    : (Array.from(text)[0] ?? "");
  return first.toLocaleUpperCase();
}

/**
 * A product photo, or a tile with the name's first letter when there is no
 * photo, the photo is not from Open Food Facts (blocked by our CSP), or it
 * fails to load. Never the browser's broken-image icon. The tile uses brand
 * tokens, never a verdict colour.
 */
export function ProductImage({
  src,
  name,
  size = "md",
  className,
}: {
  src: string | null | undefined;
  name: string;
  size?: "md" | "lg";
  className?: string;
}) {
  const usable = src?.startsWith(OFF_IMAGE_PREFIX) ? src : null;
  const [failed, setFailed] = useState(false);
  const ref = useRef<HTMLImageElement>(null);
  // An image that failed before hydration never fires onError in React.
  useEffect(() => {
    const img = ref.current;
    if (img?.complete && img.naturalWidth === 0) setFailed(true);
  }, []);
  const box = cn(
    "flex shrink-0 items-center justify-center overflow-hidden rounded-lg",
    size === "lg" ? "size-48 p-3" : "size-20 p-1.5 sm:size-24",
    className,
  );
  if (!usable || failed) {
    return (
      <div
        aria-hidden="true"
        data-testid="product-initial"
        className={cn(
          box,
          "bg-brand-soft font-bold text-brand-primary",
          size === "lg" ? "text-3xl" : "text-2xl",
        )}
      >
        {initialOf(name)}
      </div>
    );
  }
  return (
    <div className={cn(box, "bg-surface-muted")}>
      {/* biome-ignore lint/performance/noImgElement: next/image injects inline styles, blocked by our CSP */}
      <img
        ref={ref}
        src={usable}
        alt={name}
        width={size === "lg" ? 192 : 96}
        height={size === "lg" ? 192 : 96}
        onError={() => setFailed(true)}
        className="h-full w-full rounded-md object-contain"
      />
    </div>
  );
}
