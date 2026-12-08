import type { components } from "@smartnutri/api-client";

type VerdictOut = components["schemas"]["VerdictOut"];

type Translate = (key: string) => string;

const RELATIONS = ["self", "child", "parent", "spouse", "other"] as const;

/**
 * The name shown for a member's verdict (same rule as Android `memberLabel`):
 * the primary member is "You"; anyone else is their trimmed name, or, when
 * that is blank, their relation label. A non-primary member is never "You".
 */
export function memberLabel(
  member: Pick<VerdictOut, "is_primary" | "member_name" | "relation">,
  t: Translate,
): string {
  if (member.is_primary) return t("result.you");
  const name = (member.member_name ?? "").trim();
  if (name !== "") return name;
  const relation = (RELATIONS as readonly string[]).includes(member.relation)
    ? member.relation
    : "other";
  return t(`share.relation.${relation}`);
}
