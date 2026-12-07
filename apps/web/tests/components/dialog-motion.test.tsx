import { cleanup, render, screen } from "@testing-library/react";
import { afterEach, describe, expect, it } from "vitest";
import { Dialog } from "@/components/ui/Dialog";

afterEach(cleanup);

describe("Dialog motion", () => {
  it("a dialog fades and scales in", () => {
    render(<Dialog title="T" actions={null} onClose={() => {}} />);
    const dialog = screen.getByRole("dialog");
    expect(dialog.className).toContain("motion-dialog");
    expect(dialog.className).not.toContain("motion-sheet");
  });

  it("a sheet slides up and docks to the bottom on small screens", () => {
    render(
      <Dialog title="T" actions={null} onClose={() => {}} variant="sheet" />,
    );
    const dialog = screen.getByRole("dialog");
    expect(dialog.className).toContain("motion-sheet");
    expect(dialog.className).toContain("max-sm:rounded-b-none");
  });
});
