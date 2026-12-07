# Privacy notice and terms: changes of 2026-12-08 (DRAFT, pending legal review)

The drafts in `docs/launch/privacy-policy.md` and `docs/launch/terms.md` were written on 2026-11-03/04 (Plan 8). Since then Plans 9 to 12 added user types, the daily guide, the food diary, household units, custom foods and recipes, favourites and the weight log. This update makes both drafts match what the code collects and does today. Every fact below was checked in the code or the ADRs named next to it.

Nothing here has been reviewed by a lawyer. Nothing was committed.

## 1. What changed and why

### Privacy notice

| Change | Why (source) |
|---|---|
| "What we collect" now lists body-fat %, custom alerts, time zone, display name from the email address | `members.body_fat_pct` (migration 0008), `members.custom_alerts`, `accounts.timezone` (0009), `me/service.py::_default_display_name` |
| New rows: daily guide settings (direction, pace, target weight, activity, pregnancy or breastfeeding, diet split) and the frozen daily guide per day | `diary_goal_settings` (0008), `diary_days` (0009), ADR 0022, ADR 0023 |
| New row: weight log, trend and progress | `weight_logs` (0013), ADR 0025 |
| New row: user types and follow-up answers, health ones gated by `health_data` | `account_user_types` (0006), ADR 0019 |
| New row: food diary (entries, meal slots, quick add, custom foods, recipes, favourites and saved meals, own portion sizes, hide-numbers setting) | 0009 to 0012, `food_portions.account_id` (0010) |
| Problem reports listed | `product_reports.reason`, `note` (baseline) |
| "We do not collect" adds location, payment details, advertising ID | No such fields in any migration; Play data-safety draft says no ads ID |
| Daily guide and weight log are for the account holder only and never for under-18s | `diary_family_enabled = False` (`core/config.py`), `minors.min_age_for_targets: 18` (`scoring/data/targets.yaml`) |
| Consent section rewritten per purpose, including what each withdrawal stops | `core/consent.py::REQUIRED` (targets and weights need `terms` + `health_data`; diary, meal slots, foods, custom foods, recipes, favourites need `terms`), ADR 0018 + G1, ADR 0022 |
| New statement: deleting is never gated by a consent | `targets_prefs` and `weights_erase` need only `terms` (ADR 0022 and its addendum) |
| New section "AI processing": what is sent for explanations and voice (member_N, relation, age band, diet, reason codes; free-text allergens become "other"; names replaced in voice questions; the spelling-based limitation) | `analyze/explain.py` docstring and `ExplanationIn`, `voice/answer.py` docstring |
| Label reading: no longer says "may be processed outside India"; now says an India-processed model is used "at present", with a legal question | Default `callmissed_extraction_model = "gemma-4-31b"`, fallback `glm-5.3-flash`, both in `INDIA_PROCESSED_MODELS`; but `extract_label` does not enforce the allow-list or send `data_residency` (see Q5) |
| Processor table with what each receives and where | See section 3 below for how each region was checked |
| PostHog region stated as United States | Hard-coded `POSTHOG_HOST = "https://us.i.posthog.com"` in API, web and Android |
| Analytics detail: no page tracking, recording or geo lookup | Web `initAnalytics` (`autocapture: false`, `capture_pageview: false`, `disable_session_recording`, `$geoip_disable`); Android `sessionReplay = false`, `$geoip_disable` |
| Sentry: "at most a one-way coded account ID" | API `scrub_event` hashes the user id; web and Android set no Sentry user |
| Open Food Facts: we send only the barcode or the search words | `integrations/openfoodfacts.py` (`get_product`, `search_text`), User-Agent on every call |
| Sharing a result described: product and grade by default; member first name or relation plus result word only if ticked; weekly share has counts only | `apps/web/src/features/share/shareText.ts`, `share.*` strings in `packages/i18n` (ruling SH1) |
| Children: no daily guide or weight log; adult confirms parental or guardian authority and agrees for the child | `targets.yaml` minors rule; DPDP s. 9 (see Q3) |
| Retention table adds diary, guide, weigh-ins, custom foods, recipes, favourites; member deletion cascades; the anonymised AI explanation cache; catalogue products; backups placeholder; Android offline queue | `ACCOUNT_OWNED_TABLES` in `me/service.py`, `ON DELETE CASCADE` on member FKs (0008 to 0013), `explanation_cache` (baseline, no `account_id`), `products.created_by` set to NULL on erasure |
| Tombstone row says it can last longer than 7 days if the sign-in removal is being retried | `jobs/retention.py`: tombstones are purged only after `auth_deleted_at` is set |
| Erasure: "straight away and cannot be undone"; there is no restore window | `DELETE /v1/me` deletes in one transaction; no soft delete or restore exists in the code |
| Access right: the user can ask by email for a summary | DPDP s. 11; there is no in-app export endpoint |
| Grievance and contact placeholders renamed to the `[UPPER CASE]` style | Your request |
| Legal reviewer notes moved out of the public text into numbered questions (`[LEGAL REVIEW Qn]`) | The web page renders the body, so long internal notes were visible to users |

Kept on purpose (the web test `apps/web/tests/features/legal/legal.test.tsx` checks them): the G1 sentence "This covers the core service: verdicts, scans, meal logs and **reading the label photos you take**.", "Profile → Privacy and consent", "Profile → Delete account", "30 days", "information, not medical advice", the `Version:` line in the editors' note, and exactly one `[Privacy Notice](/privacy)` link in the terms.

Not included because it is not a retention rule: the 30-day limit on copying meals or saved meals onto a past day (`meals/copy.py::MAX_TARGET_AGE_DAYS`) and the 400-day limit on back-dating a weigh-in. Plan 13 (Sugar Control) and the "goal chips" rename are not built, so they are not described.

### Terms

| Change | Why |
|---|---|
| "What SmartNutri is" mentions the food diary, daily guide and weight log | Plans 10 to 12 |
| New section 3: the daily guide is an estimate, adults only, paused in pregnancy and breastfeeding; household measures and dishes are pending dietitian review; no guessing of grams; weight trend smooths swings; hiding numbers changes only the view | ADR 0022, 0023, 0024, 0025; `targets.py` `paused_pregnancy` and `not_available_minor` |
| Accounts: for a child, the user must be the parent or lawful guardian | DPDP s. 9 (see Q3) |
| Rate limits mention entries per day; some features (voice) not available to all | `rate_limit_diary_writes_per_day`, `voice_enabled = False` |
| Content: custom foods, recipes, favourites, diary and weigh-ins are private and never join the catalogue; the user controls shared messages | `custom_foods`, `recipes` are account-owned with owner-only RLS (0011) |
| New "Data sources": USDA FoodData Central (public domain) and our dishes | ADR 0024 |
| Ending: deletion is immediate and cannot be undone | `DELETE /v1/me` |
| Disputes point data complaints to the Grievance Officer | DPDP s. 8(10), s. 13 |

## 2. Placeholders you must fill in

| Placeholder | Where |
|---|---|
| `[EFFECTIVE DATE]` | Privacy notice and terms |
| `[COMPANY LEGAL NAME]` | Privacy notice and terms |
| `[REGISTERED ADDRESS]` | Privacy notice and terms |
| `[PRIVACY EMAIL]` | Privacy notice (sections 7 and Contact) |
| `[GRIEVANCE OFFICER NAME]` | Privacy notice section 7 |
| `[GRIEVANCE OFFICER EMAIL]` | Privacy notice section 7 |
| `[GRIEVANCE OFFICER PHONE]` | Privacy notice section 7 |
| `[GRIEVANCE OFFICER ADDRESS]` | Privacy notice section 7 |
| `[REPLY DAYS]` and `[RESOLVE DAYS]` | Privacy notice section 7 (see Q8 on the legal maximum) |
| `[90]` (crash report days) | Privacy notice section 6: confirm in the Sentry project's settings |
| `[BACKUP RETENTION]` | Privacy notice section 6: confirm the Supabase plan's backup window (and point-in-time recovery, if on) |
| `[CONFIRM SUPABASE REGION]` | Privacy notice section 4: confirm ap-south-1 in the Supabase dashboard for the production project, then delete the marker |
| `[CONFIRM CALLMISSED ACCOUNT REGION]` | Privacy notice section 4: confirm with CallMissed where their API and logs run, and that the production key has "India-only processing" switched on |
| `[CONFIRM REGION]` (Google sign-in) | Privacy notice section 4 |
| `[SENTRY REGION]` | Privacy notice section 4: read it from the production DSN host (`ingest.us.sentry.io`, `ingest.de.sentry.io`, ...) |
| `[CITY]` | Terms section 12 |
| `[SUPPORT EMAIL]` | Terms Contact |
| `[LIABILITY CAP AND CONSUMER-LAW CARVE-OUTS: ...]` | Terms section 10 (lawyer to write) |
| `[LEGAL REVIEW Q1]` to `[LEGAL REVIEW Q9]` | Markers in both drafts; remove each once the lawyer answers |

## 3. Where each processor runs (checked 2026-12-08)

| Processor | Region | How checked |
|---|---|---|
| Google Cloud Run (API, web, retention job) | asia-south1 (Mumbai) | **Verified:** `.github/workflows/deploy-dev.yml` region, dev URLs `*.asia-south1.run.app` in `docs/SETUP_ACCOUNTS.md`. Production is not deployed yet. |
| Supabase (database, storage, auth) | ap-south-1 (Mumbai) | **Unverified in code:** only stated in `CONTEXT.md`, `docs/ARCHITECTURE.md` and `apps/api/AGENTS.md`. The project URL does not show the region. |
| CallMissed: explanations, voice answers, STT, TTS | India-processed models | **Verified in code:** `INDIA_PROCESSED_MODELS` allow-list and `provider.data_residency = "in"` in `integrations/callmissed.py` (ADR 0021). CallMissed's own API servers and logs: **unverified**. |
| CallMissed: label reading | India-processed by default | **Partly verified:** defaults `gemma-4-31b` / `glm-5.3-flash` are on the India list, but `extract_label` does not enforce the list or send `data_residency`, so a config change could move it outside India. |
| CallMissed: WhatsApp sign-in codes | n/a today | Phone OTP is off (`CONTEXT.md`); the notice does not mention it. Add it back when it is switched on. |
| PostHog | United States | **Verified:** `us.i.posthog.com` hard-coded in API, web and Android. |
| Sentry | Unknown | **Unverified:** `SENTRY_DSN` is empty in local env files. |
| Google sign-in | Google global infrastructure | **Unverified**; very likely outside India. |
| Open Food Facts | France (non-profit) | **Unverified** host location; no personal data is sent (barcode and search words only). |

So data does leave India: analytics events to PostHog (US) and, most likely, crash reports and Google sign-in. None of it carries health data by design. See Q4.

## 4. Open questions for the lawyer

These numbers match the `[LEGAL REVIEW Qn]` markers in the drafts. My notes on the DPDP Rules 2025 are from memory and must be checked against the notified text.

- **Q1. Withdrawal versus erasure (DPDP s. 6(4), s. 8(7)).** When `health_data` is withdrawn we stop processing but keep stored health data, the daily guide settings and weigh-ins until the user deletes them (ADR 0018, ADR 0022). Saved allergies and conditions are still checked at scan time so an allergic member never sees `ok`. Is that allowed, or must we erase on withdrawal (for example after a notice period)? Is the allergy safety reason enough to keep using stored allergies after withdrawal?
- **Q2. Lawful basis for label reading and results.** Label photos go to an AI model under `terms`, not `ai_processing` (ruling G1). Results and diary logging also rest on `terms`. Is one "terms" consent specific enough under s. 6(1), or should label reading be its own consent?
- **Q3. Children (s. 9 and the Rules on verifiable parental consent).** Accounts are 18+; an adult adds children's profiles (name, birth year, sex, diet, allergies, conditions). Is the adult's in-app confirmation enough as verifiable parental consent, or do the Rules require an identity or age check of the parent (for example through a DigiLocker-style token)? Is an elderly parent's profile, added by their adult child, also a consent problem (s. 9 covers persons with disabilities with a lawful guardian; a competent adult parent consents for themselves)?
- **Q4. Cross-border transfers (s. 16).** PostHog (US), probably Sentry and Google sign-in process data outside India. Health data never goes there by design. Is a notice enough, given no country is restricted yet? Should analytics stay off until a separate consent?
- **Q5. Label-reading region.** Should we promise "processed in India" for label photos? It is the default but not enforced in code. If we promise it, engineering should add the allow-list and `data_residency` to `extract_label`.
- **Q6. Analytics and crash reports without consent.** Usage events and crash reports are sent without asking. Are they covered by "legitimate uses" (s. 7), or do they need a consent or an opt-out?
- **Q7. Proof of consent after erasure (s. 6(10)).** Account deletion erases consent records. Must we keep a minimal proof of consent after erasure, and for how long?
- **Q8. Rules on notice, breach, logs and grievances.** Please confirm, against the notified Rules: (a) the itemised notice contents (Rule 3) are met by sections 1, 2 and 7; (b) breach reporting to the Board (my understanding: within 72 hours, with users told without delay) and whether our wording is enough; (c) whether we must keep access logs for a minimum period (my understanding: one year) and how that fits "logs do not record health details"; (d) the maximum time to resolve a grievance (my understanding: 90 days), to set `[REPLY DAYS]` and `[RESOLVE DAYS]`; (e) whether any erasure-on-inactivity or 48-hour pre-erasure notice applies to us; (f) the commencement dates (my understanding: most obligations apply about 18 months after November 2025).
- **Q9. Terms.** Liability cap and consumer-protection carve-outs; whether the "as is" beta wording is enforceable; whether the daily guide (calorie targets for weight loss) or the user types ("health condition", "weight loss") make the app a medical device or bring extra duties; and whether user types that reveal a health condition need anything beyond the `health_data` consent (ADR 0019).

## 5. Follow-ups outside these two files (not done)

- **Web copy is stale until synced.** Run `pnpm --filter @smartnutri/web sync:legal` to regenerate `apps/web/src/content/legal/privacy.ts` and `terms.ts`. Until then the web test "the shipped copies match docs/launch" fails, and the site shows the old text.
- **Version.** Both drafts still say `2026-11-01`, matching `CURRENT_VERSIONS`. The privacy notice now describes new data, so after legal review bump the version in the drafts and in `apps/api/app/features/consents/policy.py` together; every user is then asked to agree again.
- **Consent screen strings** in `packages/i18n` (`consent.health_data.body`, `consent.required_note`) still list only "allergies, health conditions, goal, height and weight". They should also mention body fat, the daily guide and the weight log, in en, hi and mr.
- **Play data-safety draft** (`docs/launch/data-safety.md`) predates the diary: it says "Settings → Delete account" (the app says Profile), lacks the weight log and food diary, and links `/en/privacy#erasure`, an anchor the page does not have.
