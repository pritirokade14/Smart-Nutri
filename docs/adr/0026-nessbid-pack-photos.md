# ADR 0026: NessBid pack photos on the landing page

- **Status:** Accepted
- **Date:** 2026-12-08

## Context

The landing page wanted real Indian packs, not only illustrations. NessBid (Shree Babaji Foods) gave permission to show its brand and its pack photos on the SmartNutri website, in the project report and in the slides. The project team confirmed this permission on 2026-12-08.

SmartNutri judges packaged foods. A real brand shown next to a verdict, a claim check or a warning could read as SmartNutri rating that brand. We have no back-of-pack label photo or fixture for any NessBid product, so the engine has never checked one. Showing any answer for these packs would be made up, and it could defame the brand.

## Decision

NessBid packs appear as photos only, in one neutral section of the landing page (`apps/web/src/features/landing/components/Kitchen.tsx`, section `#kitchen`).

- **Photos only.** The pack fronts exactly as the brand published them. No recolouring, no cropping of the brand, no edits to the artwork, and no added claims.
- **Credit line.** "NessBid packs shown with permission of Shree Babaji Foods. Pack artwork as published by the brand; not analysed by SmartNutri." In en, hi and mr, from `packages/i18n`.
- **No judgement in or next to the section.** Never a verdict, status pill, Nutri-Score, claim check, "label unclear" or unknown state, warning colour or any other judgement inside the section or in the sections directly before and after it. The copy never says SmartNutri rated, tested, endorses or criticises the brand.
- **Never on the fictional packs.** The hero pack and the demo packs stay made-up and unbranded. NessBid never appears on them, or in the hero, demo, claims or trust sections.
- **Real answers later, only through the normal path.** A NessBid product may get a real answer only after a back-of-pack label photo is supplied, a fixture is added to `packages/test-fixtures`, and the change passes a nutrition-safety review.

## Consequences

- `apps/web/tests/components/nessbid-placement.test.ts` keeps the brand's images and strings inside the kitchen section. It also checks that the section sits alone between the goals and the portal, and that its copy has no judging words in any language. The landing unit test and `e2e/landing.spec.ts` check the rendered page.
- Adding another brand needs its own permission and the same rules.
- If the permission is withdrawn, remove the section and its images (`public/landing/nessbid/`) and the `landing.kitchen` strings.
