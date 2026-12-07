"use client";

import dynamic from "next/dynamic";
import { useEffect, useState } from "react";
import type { HeroLabel } from "../data/content";
import type { DemoProduct } from "../data/fixtures";
import { FULL_MOTION, markIntroSeen } from "../lib/intro";

// Heavy islands, loaded after hydration and never on the server: the page's
// text is already server-rendered and complete without them.
const Motion = dynamic(() => import("../motion/Motion"), { ssr: false });
const Stage = dynamic(() => import("../motion/Stage"), { ssr: false });

export type PackArt = { id: DemoProduct; name: string; claim: string | null };

function useMedia(query: string): boolean | null {
  const [match, setMatch] = useState<boolean | null>(null);
  useEffect(() => {
    const mq = window.matchMedia(query);
    const update = () => setMatch(mq.matches);
    update();
    mq.addEventListener("change", update);
    return () => mq.removeEventListener("change", update);
  }, [query]);
  return match;
}

export function LandingClient({
  intro,
  label,
  packs,
}: {
  intro: boolean;
  label: HeroLabel;
  packs: PackArt[];
}) {
  // three.js only for desktops with a fine pointer and motion allowed.
  const full = useMedia(FULL_MOTION);
  useEffect(() => {
    if (intro) markIntroSeen();
  }, [intro]);
  return (
    <>
      <Motion />
      {full ? <Stage label={label} packs={packs} /> : null}
    </>
  );
}
