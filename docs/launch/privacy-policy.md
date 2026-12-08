# SmartNutri AI: Privacy Notice (DRAFT)

> **DRAFT, pending legal review.** A lawyer must review this before public launch (Plan 8 Task 1 Step 5, USER). Items in `[BRACKETS]` must be filled in; `[LEGAL REVIEW Qn]` points to the numbered questions in `docs/launch/privacy-terms-changes-2026-12-08.md`.
> The web app serves this text at `/[locale]/privacy` from a generated copy: run `pnpm --filter @smartnutri/web sync:legal` after editing. The Android app opens the same web page.
>
> Version: `2026-11-01`. This matches `CURRENT_VERSIONS` in `apps/api/app/features/consents/policy.py`. Change both together (a new version asks every user to agree again).

**Effective date:** [EFFECTIVE DATE]
**Data Fiduciary:** [COMPANY LEGAL NAME], [REGISTERED ADDRESS], India.

SmartNutri AI ("SmartNutri", "we") helps you check whether a packaged food suits each member of your family, and keep a food diary. This notice explains what personal data we process, why, where, for how long, who helps us, and your rights under the Digital Personal Data Protection Act, 2023 (DPDP Act) and the Digital Personal Data Protection Rules, 2025.

**SmartNutri gives information, not medical advice.** It does not diagnose, treat, manage or cure any condition. Its daily guide is an estimate, not a diet plan or a prescription. Ask a qualified doctor or dietitian about your diet.

## 1. What we collect

| Category | What exactly | Why |
|---|---|---|
| Account data | Your email address (from Google sign-in or an email code), your sign-in identifiers, a display name taken from your email, your app language and your time zone | To sign you in, run your account and put diary entries on the right day |
| Family profiles | Each member's name or nickname, relation (for example child or parent), birth year, sex (optional) and diet (for example veg or Jain) | To give each member their own result |
| **Health data** (saved only with your `health_data` consent) | Allergies, health conditions (for example diabetes or PCOS), your own extra alerts, goal, height, weight and body-fat percentage (optional) | To check products against each member's needs |
| **Daily guide settings** (only with `health_data`) | Whether you want to lose, keep or gain weight, the pace, a target weight, activity level, whether you are pregnant or breastfeeding, and your diet split. We also save each day's calculated calorie, protein, fat and carb guide so past days do not change | To calculate your daily guide |
| **Weight log** (only with `health_data`) | The weights you enter, with the date, and the trend and progress we calculate from them | To show your weight trend and keep the daily guide steady |
| What brings you to SmartNutri | The user types you pick (for example "health condition" or "weight loss") and your answers to the short follow-up questions. Health-related types and answers are saved only with `health_data` | To choose which screens you see first. They never change a result |
| Food diary | What you log, how much, when, and in which meal (breakfast, lunch and so on); meal names you add or rename; quick entries; your own foods and recipes; favourites and saved meals; your own portion sizes (for example how many grams your katori holds); whether you hide numbers | To keep your food diary and show daily and weekly totals |
| Scans and products | Barcodes you scan, products you search for or add, label values you confirm, and the results we showed | To show results and history |
| Label photos | Photos of food labels you take | To read the label for you |
| Voice questions | Your spoken question and our spoken answer (processed, never stored) | To answer a question about a product |
| Problem reports | The reason you pick and an optional note | To fix wrong product data |
| Technical data | App version, device and browser type, crash reports and a short list of usage events | To keep the service working, secure and improving |

**We do not collect** a member's full date of birth, your location, your contacts, identity documents or payment details. We do not use an advertising ID.

The daily guide and the weight log are for your own profile. They are not available for anyone under 18.

## 2. Purposes and consent

We ask for three separate consents. You can give or withdraw each one at any time in **Profile → Privacy and consent**. Withdrawing is as easy as giving consent.

- **`terms`:** to use the service under our Terms. This covers the core service: verdicts, scans, meal logs and **reading the label photos you take**. It also covers the food diary, meals, your own foods and recipes, favourites, and product search. To read a label, we send the photo to an AI model. The photo holds no family or health data, and we remove its location and other hidden details (EXIF) first.
- **`health_data`:** to save and use your family's health data: allergies, conditions, goal, height, weight and body fat; the daily guide and its settings; the weight log; and health-related user types and answers.
- **`ai_processing`:** to send a short summary of a result, with names and IDs removed, to an AI model that writes an explanation of the result, and to answer voice questions. This consent is optional; without it you still get every result.

Results (`ok`, `caution`, `unknown`, `avoid`) and every number in the daily guide are calculated by our own rules, never by an AI model. AI only reads labels, explains results and answers voice questions. [LEGAL REVIEW Q2]

**What happens when you withdraw a consent:**

- **`health_data`:** we stop saving new health details, stop calculating your daily guide, and stop showing or adding to your weight log. Your food diary keeps working. Health details you already saved stay stored until you delete them. Allergies and conditions already saved are still checked when you scan, so a product is never shown as fine for someone with a saved allergy. [LEGAL REVIEW Q1]
- **`ai_processing`:** we stop sending anything to AI models for explanations and voice answers.
- **`terms`:** you cannot check, scan or log food until you agree again. Your saved data stays until you delete it or your account.

Deleting data never needs a consent: you can always delete a member, your daily guide settings, a weigh-in or all weigh-ins, a diary entry, your own foods and recipes, favourites, or your whole account.

## 3. AI processing

- **Label reading.** The label photo, with location and hidden details removed, goes to an AI model that reads the printed values. You check and confirm the values before they are saved.
- **Explanations and voice answers** (only with `ai_processing`). We send the product's facts and, for each member, only a code such as "member 1", their relation, an age band and their diet, plus the reason codes from our rules (these can name an allergen or condition from our standard list, for example "contains milk"). We never send names, emails, IDs, or allergies and conditions you typed in your own words. For voice, we turn your speech into text, replace the names of your family members with "this member", and send the question. Name removal works on the spelling you saved, so a nickname or a different spelling might get through; we never store or log the question.
- **Where.** For explanations, voice questions and spoken answers we only use AI models that our provider lists as processed in India, and we ask for India-only processing on every request. Label reading also uses an India-processed model at present. [LEGAL REVIEW Q5]
- An AI model never decides a result and cannot change one.

## 4. Where your data is stored and who helps us

**We do not sell your data and we show no ads.** These service providers process data for us under contract (data processors):

| Provider | What they do | What they receive | Where |
|---|---|---|---|
| Supabase | Database, file storage, sign-in | All account, family, health and diary data; label photos | Mumbai, India [CONFIRM SUPABASE REGION] |
| Google Cloud (Cloud Run) | Runs our servers and the daily clean-up job | Data passing through our servers | Mumbai, India |
| CallMissed | AI models for label reading, explanations, speech-to-text and text-to-speech | Label photos; anonymised result summaries; voice audio and the question text | AI models processed in India [CONFIRM CALLMISSED ACCOUNT REGION] |
| Google | Google sign-in, if you choose it | Your sign-in with Google | [CONFIRM REGION], may be outside India |
| Sentry | Crash reports | Error details with request content, personal data and health data removed; at most a one-way coded account ID | [SENTRY REGION], may be outside India |
| PostHog | Usage analytics | A short list of named events (for example "scan completed") with no health data, names, emails, search words or product details; a random or one-way coded ID | United States |

Crash reports and analytics **never receive health data**, member names, emails or what you typed. Analytics have no page tracking, screen recording or location lookup. [LEGAL REVIEW Q4, Q6]

**Open Food Facts.** When you scan a barcode or search for a product, our server may ask Open Food Facts (openfoodfacts.org) for product information. We send only the barcode or the search words, never your account or any personal data. Open Food Facts data is available under the Open Database License (ODbL), and we credit it wherever we show it.

**Sharing a result.** You can share a product result from your device, for example on WhatsApp. By default the message has only the product name and its grade. You can choose to add a member's result: then it also has that member's first name (or relation, such as "Child") and their result word. It never includes allergies, conditions or nutrient numbers. The weekly share has only counts (products checked, items logged). We do not send these messages; your device's share menu does.

We may also disclose data where Indian law requires it.

## 5. Children and other family members

SmartNutri accounts are for adults (18+). An adult may add profiles for children and elderly parents and manage them. By adding a member, you confirm that you are their parent, lawful guardian or otherwise authorised to provide their data, and that, for a child, you agree as their parent or guardian to the processing in this notice. [LEGAL REVIEW Q3]

For children we do not calculate a daily guide or keep a weight log, we do not track their behaviour, and we show them no ads. Children's profiles are used only to give results for products.

## 6. How long we keep data

| Data | Kept for |
|---|---|
| Label photos | **30 days**, then deleted automatically. We keep them without location or other hidden details (EXIF): both apps remove these before upload, and our server removes them again when it reads the photo. The values you confirmed stay with the product. |
| Voice recordings | **Never stored.** Your recording is used only to answer your question. Our spoken answer is sent straight to your device and is not kept on our servers; the app keeps it only while the answer is open. The text of your question and of the answer are not stored either. |
| Account, family profiles and health data | Until you delete them or delete your account |
| Food diary, daily guide settings and saved daily guides, weight log, your own foods and recipes, favourites | Until you delete them or delete your account. Deleting a member deletes that member's diary, guide and weigh-ins. |
| Consent records | Until you delete your account. [LEGAL REVIEW Q7] |
| Record that an account was deleted | **7 days** after deletion (longer only if removing the sign-in failed and is being retried): only the account's internal ID and the time, so that a sign-in from before the deletion cannot bring the account back |
| Products you added to the shared catalogue | They stay in the catalogue after you delete your account, with no link to you |
| AI explanations | A copy of each explanation is kept to avoid paying for it twice. It holds no names, emails or IDs and is not linked to your account. |
| Crash reports | Up to [90] days, in the provider's retention settings |
| Backups | Up to [BACKUP RETENTION] days in our database provider's backups, then overwritten |

If you use the Android app without a connection, entries you log are kept on your phone until they reach our servers.

## 7. Your rights

- **Access and correction.** You can see and edit your family profiles, health details, daily guide settings, diary and weigh-ins in the app. You can also ask us for a summary of your personal data, what we do with it and who we share it with: write to [PRIVACY EMAIL].
- **Withdraw consent.** Use Profile → Privacy and consent (see section 2 for what changes).
- **Erasure.** Profile → Delete account permanently deletes your account, family profiles, health data, scans, food diary, daily guides, weigh-ins, your own foods and recipes, favourites, label photos and consent records, and removes your sign-in. It happens straight away and cannot be undone. Products you added to the shared catalogue stay, with no link to you. You can also delete single items (a member, a diary entry, a weigh-in, your daily guide settings) at any time, or ask us at [PRIVACY EMAIL].
- **Grievance redressal.** Our Grievance Officer is [GRIEVANCE OFFICER NAME], [GRIEVANCE OFFICER EMAIL], [GRIEVANCE OFFICER PHONE], [GRIEVANCE OFFICER ADDRESS]. We reply within [REPLY DAYS] days and resolve your complaint within [RESOLVE DAYS] days. If you are not satisfied, you may complain to the Data Protection Board of India.
- **Nominate.** You may nominate another person to exercise these rights for you if you die or cannot act yourself. Contact the Grievance Officer.

## 8. Security

Data is encrypted in transit (HTTPS) and at rest. Each account can reach only its own data (row-level security). Label photos are in private storage and reached only through short-lived links. Voice audio is never stored. Our server logs are built not to record your health details, what you typed or what you said. If a personal data breach happens, we will tell you and the Data Protection Board of India as the law requires.

## 9. Changes

If we change this notice in a way that affects your consent, we show the new version in the app and ask you to agree again before continuing.

## Contact

[PRIVACY EMAIL] · Grievance Officer: see section 7.
