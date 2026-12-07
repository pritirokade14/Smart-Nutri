type GraphemeSegmenter = new (
  locale?: string,
  options?: { granularity: "grapheme" },
) => { segment(s: string): Iterable<{ segment: string }> };

/**
 * The first letter (grapheme, so a Devanagari letter keeps its marks) of a
 * name, upper-cased, for initial tiles and avatars. "" for an empty name.
 */
export function initialOf(name: string): string {
  const text = name.trim();
  if (text === "") return "";
  const Segmenter = (Intl as typeof Intl & { Segmenter?: GraphemeSegmenter })
    .Segmenter;
  const first = Segmenter
    ? (new Segmenter(undefined, { granularity: "grapheme" })
        .segment(text)
        [Symbol.iterator]()
        .next().value?.segment ?? "")
    : (Array.from(text)[0] ?? "");
  return first.toLocaleUpperCase();
}
