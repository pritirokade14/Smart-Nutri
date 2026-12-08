import { getImageProps } from "next/image";
import { useTranslations } from "next-intl";
import { LandingImage } from "./LandingImage";

// Permission and rules: docs/adr/0026-nessbid-pack-photos.md
//
// Real NessBid packs (Shree Babaji Foods), shown with the brand's
// permission, as photographs only: the pack fronts exactly as the brand
// published them, standing on a kitchen counter.
//
// Brand safety (tests/components/nessbid-placement.test.ts): this section is
// the only place on the page that shows them, and it never shows a verdict,
// a status, a score, a claim check or any judgement, and never says that
// SmartNutri rated, tested or endorses these products. Keep it that way:
// nothing evaluative belongs here.

/** The pack fronts in public/landing/nessbid (591 × 886, transparent). */
export const NESSBID_PACKS = [
  "cardamom",
  "kashmiri_chilli",
  "cinnamon",
  "cumin",
  "dry_ginger",
  "black_pepper",
  "clove",
] as const;
type Pack = (typeof NESSBID_PACKS)[number];

const FILE: Record<Pack, string> = {
  cardamom: "cardamom",
  kashmiri_chilli: "kashmiri-chilli",
  cinnamon: "cinnamon",
  cumin: "cumin",
  dry_ginger: "dry-ginger",
  black_pepper: "black-pepper",
  clove: "clove",
};

function PackPhoto({ pack, alt }: { pack: Pack; alt: string }) {
  const {
    props: { style: _style, ...props },
  } = getImageProps({
    src: `/landing/nessbid/${FILE[pack]}.webp`,
    alt,
    width: 591,
    height: 886,
    sizes: "(min-width: 768px) 16vw, 30vw",
    quality: 75,
    loading: "lazy",
  });
  // biome-ignore lint/performance/noImgElement: next/image's srcset without its blocked inline style
  return <img {...props} alt={alt} className="lp-kpack-img" decoding="async" />;
}

/** Packs from an Indian kitchen: a photo strip, credit included. */
export function Kitchen() {
  const l = useTranslations("landing.kitchen");
  return (
    <section
      id="kitchen"
      data-lp-kitchen
      aria-labelledby="kitchen-title"
      className="lp-kitchen lp-px"
    >
      <div className="lp-kitchen-head">
        <h2 id="kitchen-title" className="lp-h2">
          {l("title")}
        </h2>
        <p className="max-w-xl text-lg text-lp-muted">{l("body")}</p>
      </div>
      <figure className="lp-kitchen-fig">
        <div className="lp-kitchen-scene">
          <LandingImage
            name="kitchen-counter"
            alt={l("backdrop_alt")}
            sizes="(min-width: 1024px) 90vw, 100vw"
            className="lp-kitchen-bg"
          />
          <ul className="lp-kitchen-packs" aria-label={l("list_label")}>
            {NESSBID_PACKS.map((p, i) => (
              <li key={p} className={`lp-kpack lp-kpack-${i + 1}`}>
                <PackPhoto pack={p} alt={l(`pack_alt.${p}`)} />
              </li>
            ))}
          </ul>
        </div>
        <figcaption className="lp-fine" data-testid="nessbid-credit">
          {l("credit")}
        </figcaption>
      </figure>
    </section>
  );
}
