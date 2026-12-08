/**
 * Session cookie set after the intro loader has played once. Functional
 * only (no identifier, no expiry: the browser drops it when the session
 * ends); the server reads it to skip the loader on later views.
 */
export const INTRO_COOKIE = "sn_intro";

export function markIntroSeen(): void {
  const secure = window.location.protocol === "https:" ? "; Secure" : "";
  // biome-ignore lint/suspicious/noDocumentCookie: a plain session flag, no Cookie Store API in all browsers
  document.cookie = `${INTRO_COOKIE}=1; Path=/; SameSite=Lax${secure}`;
}

/** The 3D stage: a desktop-width window, fine pointer, motion allowed. */
export const FULL_MOTION =
  "(min-width: 1024px) and (pointer: fine) and (prefers-reduced-motion: no-preference)";
/** Custom cursor, tilt and magnetic buttons: any fine-pointer desktop. */
export const FINE_POINTER =
  "(min-width: 768px) and (pointer: fine) and (prefers-reduced-motion: no-preference)";
export const REDUCED_MOTION = "(prefers-reduced-motion: reduce)";
