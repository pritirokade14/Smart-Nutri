import { describe, expect, it } from "vitest";
import { memberLabel } from "@/features/analysis/lib/memberLabel";

type Member = Parameters<typeof memberLabel>[0];

const t = (key: string) => key;
const m = (over: Record<string, unknown>) =>
  ({
    is_primary: false,
    member_name: "Asha",
    relation: "child",
    ...over,
  }) as Member;

describe("memberLabel", () => {
  it("primary is You", () => {
    expect(
      memberLabel(
        m({ is_primary: true, member_name: "Me", relation: "self" }),
        t,
      ),
    ).toBe("result.you");
    expect(
      memberLabel(
        m({ is_primary: true, member_name: "", relation: "self" }),
        t,
      ),
    ).toBe("result.you");
  });
  it("uses the trimmed name", () => {
    expect(memberLabel(m({ member_name: "  Asha  " }), t)).toBe("Asha");
  });
  it.each(["child", "parent", "spouse", "other", "self"])(
    "blank name falls back to the %s relation label",
    (relation) => {
      expect(memberLabel(m({ member_name: "", relation }), t)).toBe(
        `share.relation.${relation}`,
      );
    },
  );
  it("whitespace-only is never You", () => {
    const label = memberLabel(
      m({ member_name: "   \t", relation: "parent" }),
      t,
    );
    expect(label).toBe("share.relation.parent");
    expect(label).not.toBe("result.you");
  });
  it("unknown relation falls back to other", () => {
    expect(memberLabel(m({ member_name: "", relation: "cousin" }), t)).toBe(
      "share.relation.other",
    );
  });
});
