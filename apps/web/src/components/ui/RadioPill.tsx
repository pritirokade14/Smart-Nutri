import type { InputHTMLAttributes, ReactNode } from "react";

/**
 * A pill-style radio option. The input is a real radio (keyboard, screen
 * readers) kept visually hidden; the pill shows the checked and focus states.
 */
export function RadioPill({
  children,
  ...props
}: Omit<InputHTMLAttributes<HTMLInputElement>, "type" | "className"> & {
  children: ReactNode;
}) {
  return (
    <label className="flex min-h-11 cursor-pointer items-center gap-2 rounded-full border border-border-default bg-surface-default px-4 text-md text-text-primary has-[:checked]:border-brand-primary has-[:checked]:bg-brand-soft has-[:checked]:font-semibold has-[:disabled]:cursor-not-allowed has-[:disabled]:opacity-50 has-[:focus-visible]:outline-2 has-[:focus-visible]:outline-offset-2 has-[:focus-visible]:outline-brand-primary">
      <input type="radio" className="sr-only" {...props} />
      {children}
    </label>
  );
}
