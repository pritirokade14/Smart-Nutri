import type Lenis from "lenis";

// The page's one Lenis instance, shared by the Motion and Stage islands.
let instance: Lenis | null = null;

export function setLenis(l: Lenis | null): void {
  instance = l;
}

export function getLenis(): Lenis | null {
  return instance;
}
