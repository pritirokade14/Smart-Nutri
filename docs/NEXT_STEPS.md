# SmartNutri: next steps and updates

_Started 2026-12-08. A living list of what we could add or improve. Nothing here is decided until it moves into a plan in `docs/superpowers/plans/`._

Legend: 📌 already planned in the docs · Effort S (≤ half a day) / M (1–3 days) / L (a week or more)
Every feature still follows AGENTS.md: rules engine decides, LLM only explains; unknown is not safe; strings in i18n; parity on Android and web; no medical claims.

## 1. New features

| # | Idea | Why | Effort |
|---|---|---|---|
| 1 | 📌 **Sugar Control**: glucose log, timeline linking readings to meals, patterns, lab log (HbA1c), doctor report PDF (Plan 13) | Biggest user group (diabetes, prediabetes, PCOS); plan written, 2 tasks half-done on WIP branches | L |
| 2 | **WhatsApp bot**: send a label photo or barcode on WhatsApp, get the family verdict back | Families live on WhatsApp; CallMissed WhatsApp is already available | M–L |
| 3 | **Meal photo logging**: photograph a thali, AI suggests dishes and portions, the user confirms | Much faster diary logging; keeps the "user confirms" rule | M |
| 4 | **Reminders and notifications**: log meals, weigh-in day, weekly summary | Daily habit, retention | M |
| 5 | **Shopping list** with "healthier swap" suggestions | Turns verdicts into action at the shop | M |
| 6 | **Water and steps** (Health Connect / Google Fit) | Fuller daily picture | M |
| 7 | **Family invites**: other adults join the same family and log too | Real shared family use | L |
| 8 | **Android home-screen widget**: Scan + calories left | One tap from the home screen | S–M |
| 9 | **Installable web app (PWA)** with an offline diary | App-like web experience | M |
| 10 | 📌 **Adaptive calorie target** from the weight trend (flag exists, off) | Better weight-loss guidance | M |
| 22 | **Barcode-free search by photo of the product front** (AI suggests the product, user confirms) | Loose/unbranded or worn packs | M |
| 23 | **Restaurant / street-food guide**: common Indian dishes with typical portions and swaps | Eating out is a big gap in packaged-food apps | M |
| 24 | **Festival and fasting modes** (Navratri, Ramzan, Ekadashi, Jain paryushan) with suitable-food filters | Very Indian need; strong differentiation | M |
| 25 | **Kids' corner**: tiffin/lunchbox checker and school-snack ideas per child | Family health managers | M |
| 26 | **Pregnancy and new-mother profile** (pending clinician rules) | "Mom & Baby" goal from the next-phase list | L |
| 27 | **Elderly mode**: larger text, simpler screens, read-aloud verdicts in Hindi/Marathi | Parents and grandparents | M |
| 28 | **Medicine–food interaction notes** (e.g. grapefruit, high-vitamin-K foods) as information only, clinician-approved list | Elderly and chronic-condition users; must stay information, not advice | L |
| 29 | **Weekly AI coach summary**: plain-language recap of the diary and scans (LLM explains, never decides) | Engagement; uses existing explanation pipeline | M |
| 30 | **Goals and streaks**: gentle streaks for logging, no shaming | Habit building | S–M |
| 31 | **Recipe builder from a photo of a recipe or a cookbook page** (user confirms ingredients) | Home cooking is most of Indian eating | M |
| 32 | **Regional languages beyond Hindi/Marathi**: Gujarati, Tamil, Telugu, Bengali, Kannada | Reach; i18n is already structured for it | M per language |

## 2. Updates to what exists

| # | Idea | Effort |
|---|---|---|
| 11 | 📌 **Goal chips**: rename 6 user types to 7 goals (Eat Healthy, Lose Weight, Build Muscle, Sugar Control, Heart Health, Allergy Safe, My Diet) | M |
| 12 | 📌 **Solo mode** (`FEATURE_FAMILY` flag; data kept per member) | S–M |
| 13 | 📌 **Share-card images** (`og:image`) for result and product links | M |
| 14 | **Email login on** (needs domain + email sender) | S after domain |
| 15 | **Grow the product database**: confirmed label scans shared with all users, "report wrong data" flow | M |
| 16 | **Voice answers in Hindi and Marathi** beyond the result page | S–M |
| 33 | **Thresholds aligned with ICMR-NIN 2024 / FSSAI** after clinician review (evidence pack in `.research/clinician-evidence-2026-12-08.md`) | M |
| 34 | **Native-speaker sign-off** of hi/mr strings (AI review in `.research/i18n-review-2026-12-08.md`) | S (fixes) + reviewer time |
| 35 | **Compare up to 3–4 products** and "best for my family" ordering by verdicts only | M |
| 36 | **History you can filter** (by member, verdict, date) and export | S–M |

## 3. Behind the scenes

| # | Idea | Effort |
|---|---|---|
| 17 | **Weekly automatic database backup** (free Supabase has none) | S |
| 18 | **Uptime alert** for the API and web (email/WhatsApp) | S |
| 19 | **Android end-to-end tests** on an emulator | M |
| 20 | **Admin dashboard**: users, scans/day, AI spend, user reports | M |
| 21 | **Custom domain** (e.g. smartnutri.in) | S + yearly fee |
| 37 | **Upgrade Next.js** (current version flagged by its security advisory check) | S |
| 38 | **Production environment** separate from dev (Supabase prod, Cloud Run prod, prod CallMissed key) | M |
| 39 | **Release signing + Play closed test** (12+ testers × 14 days) | S (code) + user steps |
| 40 | **AI cost guard**: daily spend alert and per-feature cost dashboard | S–M |
| 41 | **Performance budget**: Lighthouse/Web Vitals checks, APK size reduction (split per ABI, ~98 MB today) | S–M |
| 42 | **Crash and error triage routine** (Sentry alerts to WhatsApp/email) | S |

## 4. Growth and business

| # | Idea | Effort |
|---|---|---|
| 43 | **Public SEO product pages** at scale ("Is X good for diabetics?" style, information only) with Open Food Facts credit | M |
| 44 | **Referral / invite a family member** link | S–M |
| 45 | **Dietitian / clinic partner view**: a member shares a read-only report with their dietitian | L |
| 46 | **Freemium plan**: free scans and diary; paid for AI explanations, voice, doctor report, more family members | M (+ payments) |
| 47 | **Brand-neutral "healthier choice" badge** for products with good verdicts across common profiles (no paid placement) | M |
| 48 | **Content**: short Hindi/Marathi reels on reading labels (fits the existing reel tooling) | S per reel |
| 49 | **Feedback inside the app** (thumbs up/down on verdict usefulness, free-text) | S |
| 50 | **Demo mode**: a sample family and sample products so a demo works without real data or sign-in | S–M |

## Suggested order

1. Current UI wave (in progress), then translations fixes, Next.js upgrade and the safety review.
2. Quick wins: #50 demo mode, #17 backups, #18 uptime alert, #49 in-app feedback, #37 Next.js.
3. #1 Sugar Control (Plan 13).
4. #2 WhatsApp bot and #3 meal photo logging.
5. #11 goal chips, #24 festival/fasting modes, #27 elderly mode.
