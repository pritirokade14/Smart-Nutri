import { getImageProps } from "next/image";

/** The landing photos (public/landing), with their intrinsic sizes. */
export const PHOTOS = {
  "step-scan": [1536, 1024],
  "step-check": [1536, 1024],
  "step-answer": [1536, 1024],
  "food-biscuit": [1024, 1024],
  "food-namkeen": [1024, 1024],
  "food-cola": [1024, 1024],
  "food-curd": [1024, 1024],
  "claim-sugar-free": [1536, 1024],
  "claim-whole-wheat": [1536, 1024],
  "people-young": [1536, 1024],
  "goal-condition": [1024, 1536],
  "goal-family": [1024, 1536],
  "goal-fitness": [1024, 1536],
  "goal-weight": [1024, 1536],
  "goal-allergy": [1024, 1536],
  "goal-better": [1024, 1536],
  "cta-evening": [1536, 1024],
  "kitchen-counter": [1536, 1024],
} as const;
export type PhotoName = keyof typeof PHOTOS;

/**
 * A responsive, optimised photo (next/image srcset via getImageProps) drawn
 * as a plain <img>. next/image's own component writes a style="" attribute,
 * which our nonce-only style-src blocks; layout comes from className instead.
 */
export function LandingImage({
  name,
  alt,
  sizes,
  className,
  eager = false,
}: {
  name: PhotoName;
  alt: string;
  sizes: string;
  className?: string;
  eager?: boolean;
}) {
  const [width, height] = PHOTOS[name];
  const {
    props: { style: _style, ...props },
  } = getImageProps({
    src: `/landing/${name}.jpg`,
    alt,
    width,
    height,
    sizes,
    quality: 75,
    loading: eager ? "eager" : "lazy",
  });
  // biome-ignore lint/performance/noImgElement: next/image's srcset without its blocked inline style
  return <img {...props} alt={alt} className={className} decoding="async" />;
}
