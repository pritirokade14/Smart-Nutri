// A tiny client-side channel between the demo (React state) and the 3D
// Stage island, which mounts later and only on desktops. The Stage reads the
// current product on mount, then follows changes. No verdict data passes
// through here: only which product is in front, and which way it spun.

type Listener = (index: number, direction: 1 | -1) => void;

let current = 0;
const listeners = new Set<Listener>();

export const demoBus = {
  get index() {
    return current;
  },
  set(index: number, direction: 1 | -1) {
    current = index;
    for (const l of listeners) l(index, direction);
  },
  on(listener: Listener) {
    listeners.add(listener);
    return () => {
      listeners.delete(listener);
    };
  },
};
