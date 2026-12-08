import {
  Noto_Sans,
  Noto_Sans_Devanagari,
  Plus_Jakarta_Sans,
} from "next/font/google";

// Self-hosted at build time by next/font (served from /_next/static, so the
// CSP's font-src 'self' holds). Latin first, then Devanagari for hi and mr;
// globals.css stacks them in --font-sans.
export const latin = Noto_Sans({
  subsets: ["latin"],
  variable: "--font-latin",
  display: "swap",
});

export const devanagari = Noto_Sans_Devanagari({
  subsets: ["devanagari"],
  variable: "--font-deva",
  display: "swap",
});

export const fontVariables = `${latin.variable} ${devanagari.variable}`;

// Headings on the public pages (landing v3, "Forest"). Latin only: Hindi and
// Marathi headings fall through to Noto Sans Devanagari glyph by glyph
// (globals.css --font-display). Loaded by the public layout only, so the
// logged-in app never downloads it.
export const display = Plus_Jakarta_Sans({
  subsets: ["latin"],
  weight: ["600", "700", "800"],
  variable: "--font-jakarta",
  display: "swap",
});
