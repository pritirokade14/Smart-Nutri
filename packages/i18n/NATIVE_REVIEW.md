# Native-speaker review: hi and mr

**Status: none of the Hindi (`hi.json`) or Marathi (`mr.json`) strings have been reviewed by a native speaker.** Every key in both files needs a review before release. Health wording comes first: `common.disclaimer`, `verdict.*`, `status.*`, `reason.*`, `reason_variant.*`, `claim_reason.*`, `allergen.*`, `diet.*` and `nutrient.*`.

Reviewers should check that the tone stays informational ("may not suit", "check with your doctor"). Nothing should read as a diagnosis or a definite medical instruction, and no string should say the app treats, manages or cures anything.

Tick an item once a native speaker has signed it off, and note who signed it off in the PR.

## Specific flags

### Tone ("may not", not "does not")
- [ ] **hi**: `diet_violation`, `reason_variant.diet_violation_mark_only`, `carbs_per_serving_high` and `age_unknown` now use the "शायद … न हो" construction. The old "उपयुक्त नहीं हो सकता" and "मेल नहीं खा सकता" read as more definite than "may not". Confirm the new wording reads naturally and stays tentative.
- [ ] **mr**: the same keys use "कदाचित … नसेल / जुळणार नाही". Confirm the tone.

### Allergen labels
- [ ] **hi/mr `allergen.tree_nut`**: the old "सूखे मेवे" and "सुकामेवा" also mean dried fruit (raisins, dates). That is misleading for someone with a nut allergy. These are now "ट्री नट्स (बादाम, काजू, अखरोट आदि)" and "ट्री नट्स (बदाम, काजू, अक्रोड इ.)". Check whether "ट्री नट्स" is understood, or whether a listed-examples label alone is clearer.
- [ ] **hi `allergen_contains` / `allergen_may_contain`**: "बचने वाली सूची" ("avoid list") sounds awkward. "परहेज़ की सूची" may be better.
- [ ] **hi gender agreement with `{allergen}`**: "इसमें {allergen} हो सकता है, जो …" is masculine, but some allergens are feminine (मूँगफली, सरसों). Rephrase the sentence so it does not agree with the interpolated noun.

### Marathi grammar and vocabulary
- [ ] **mr जे/जो/जी agreement**: `allergen_contains`, `allergen_may_contain`, `child_caffeine`, `infant_*` and `infant_honey` use a relative pronoun whose gender must match the noun. With `{allergen}` that noun is interpolated, so it can be दूध (n.), मोहरी (f.) or तीळ (m.). Rephrase these to avoid agreement with the placeholder.
- [ ] **mr `auth.verify` "पडताळा"**: check that it is natural as a button label ("पडताळणी करा"?).
- [ ] **mr `error.validation_error` "अधोरेखित"**: this means "underlined", but the UI highlights fields. Consider "ठळक केलेली" or "चिन्हांकित".

### Terms
- [ ] **hi/mr `diet.eggetarian` "अंडाहारी"**: this is a coinage. Check whether users understand it, or whether "एगिटेरियन" or the descriptive form is better.
- [ ] **hi "अतिरिक्त चीनी" / "अतिरिक्त शर्करा" for "added sugar"**: compare with the Hindi wording on Indian (FSSAI) labels. Also, the file mixes चीनी (`infant_added_sugar`, `claim.no_added_sugar`, `claim_reason.added_sugar_ingredient`) with शर्करा (`added_sugars`). Pick one.
- [ ] **hi/mr `nutrient.*`**: these labels are interpolated mid-sentence (`{nutrient}`). Check that "शर्करा (चीनी)", "ऊर्जा (कैलोरी)", "फॅट (स्निग्ध पदार्थ)" and similar read well inside `nutrient_missing`, `reason_variant.nutrient_missing_low_confidence` and `claim_reason.nutrient_missing`.
- [ ] **`{high_in}` in `cardio_risk_high_in`**: this renders a joined list of `nutrient.*` labels ("संतृप्त वसा और नमक"). Check the sentence with one item and with two.
- [ ] **"100 ग्राम/मि.ली." and "100 ग्रॅम/मि.ली."**: check that the abbreviation is readable. Also check word order around it in `sugar_*`, `salt_*`, `energy_dense`, `child_salt_high`, `infant_*_high` and `claim_reason.exceeds_limit`.
- [ ] **`infant_honey`**: the hi "इससे बड़े छोटे बच्चों" and mr "त्याहून मोठ्या लहान मुलांसाठी" stand in for "toddlers". The phrasing is clumsy. Keep the meaning: honey is not advised under 1 year, and parents should ask a doctor for children aged 1 to 2.
- [ ] **hi `cardio_risk_high_in` "ब्लड शुगर पर ध्यान रखने वाले लोगों"**: check the register. It must not imply the app manages a condition.
- [ ] **`child_sugar_*`**: in hi and mr, the `{basis, select}` phrase starts the sentence ("एक सर्विंग में …", "एका सर्व्हिंगमध्ये …"). Check the sentence with both branches.

## Changed in the review-fix commit (all need review)

The following were rewritten or added: all of `reason.*` that mention amounts, the infant band ("under 2" / "2 साल से छोटे" / "2 वर्षांखालील"), `misleading_sugar_claim`, `nutrient_missing`, `cardio_risk_high_in`, `age_unknown`, every `reason_variant.*` and `nutrient.*` key, and `claim_reason.exceeds_limit`, `below_minimum`, `nutrient_missing` and `no_standard`.

## Added in Plan 2 Tasks 12 and 14 (sign-in)

- [ ] **hi/mr `auth.phoneLabel`, `auth.error`**: machine drafts. Need native review; check the error's tone (no blame).
- [ ] **hi/mr `auth.change`**: machine draft ("बदलें" / "बदला"). Needs native review.

## Added in the Plan 2 final-review fixes (R36)
- [ ] **hi/mr `error.{unauthorized,forbidden,method_not_allowed,http_error}`**: machine drafts for generic HTTP errors. Check the tone (no blame) and "समर्थित" (hi/mr) for "supported"; a plainer word may read better.

## Added for Plan 3 (M1 scan and result screens)
- [ ] **hi/mr `scan.*`, `result.*` (use the existing `nutriscore.calculated_by` for the score label), `attribution.off`, `error.{invalid_barcode,product_not_found,off_unavailable,member_not_found,invalid_product_ref}`, `home.scan_cta`, `result.you`**: machine drafts. Check "न्यूट्री-स्कोर"/"न्यूट्री-स्कोअर" transliteration and the tone of the "busy" message.

### Public product page (Plan 3 Task 9)
- [ ] **hi/mr `product.public_cta`, `product.meta_title`, `product.meta_description`**: machine drafts. Check that the page title reads naturally in search results and that the description keeps the "information, not medical advice" wording.
- [ ] **hi/mr `product.claims_heading`, `product.label_says`**: machine drafts. The framing must read as "the pack claims this", never as SmartNutri endorsing the claim.

### Verdict fallback and profile notes (R20/R21)
- [ ] **hi/mr `verdict.reason_unavailable`, `verdict.profile_not_set_up`, `verdict.show_all_reasons`, `verdict.hide_reasons`**: machine drafts. Check tone (informational, tentative) and that "profile not set up" reads naturally.

## Added for Plan 4 (M2 label scan, Task 5: saving a product)
- [ ] **hi/mr `error.{scan_not_found,implausible_value,product_exists}`**: machine drafts. Check that `implausible_value` reads as "please check these numbers", not as blaming the user, and that "सहेजा गया" (hi) and "जतन केले" (mr) are natural for "saved".

## Added for Plan 4 Task 4 (label photo upload and extraction)
- [ ] **hi/mr `error.{scan_image_not_found,image_too_large,unsupported_image,extraction_failed,extraction_unavailable,storage_unavailable}`**: machine drafts. Check the tone (no blame), that "जानकारी खुद भरें" / "माहिती स्वतः भरा" reads as the "enter manually" path, and that "8 MB" and the format names (JPEG, PNG, WebP) stay as written.

## Plan 4 Task 7 (label capture and confirm screen)
- [ ] **hi/mr `label.*`, `notfound.go_to_label`**: machine drafts. Check "जानकारी खुद भरें" / "माहिती स्वतः भरा" (enter manually) and that the photo wording reads naturally.
- [ ] **hi/mr `confirm.*`** (`title`, `subtitle`, `field.*`, `serving_size`, `ingredients`, `add_ingredient`, `claims`, `veg_mark.*`, `save`, `category`, `category_option.*`, `sodium_unit`, `sodium_unit_option.*`, `basis`, `basis_option.*`, `choose_required`, `withheld_hint`, `confirm_value`, `derived_per_serving`, `leave_blank_hint`, `allergen_statement`, `may_contain_statement`, `not_medical_advice`): machine drafts. Units (g, mg, kcal, kJ) and "100 g" stay as written. Check the nutrient names (added sugars, "तंतू" for fibre in mr) and that the may-contain statement reads as the pack's own wording.
- [ ] **hi/mr `warning.*`** (`implausible_value`, `per_100g_missing`, `basis_mismatch`, `per_serving_ignored`, `energy_mismatch`, `kcal_kj_mismatch`, `salt_sodium_mismatch`, `unit_unconfirmed`, `low_confidence`, `category_unknown`, `category_check`, `unreadable_field`, `upper_bound`, `derived_from_serving`): machine drafts. **Check the tone**: each must be calm, non-blaming and say what to check on the pack. Check that "कम" / "कमी" in `upper_bound` clearly means "less than".

## Plan 4 Task 9 (web confirm screen)
- [ ] **hi/mr `confirm.{name,brand,sodium,veg_mark_title,remove_ingredient,clear_statement_confirm,open_existing}`**: machine drafts. Check that `clear_statement_confirm` reads as a deliberate "the pack has no such statement" confirmation (it gates removing the allergen or may-contain text), and that `sodium` works as a field label next to the separate mg/g picker.

## Plan 4 round B (Android label capture)
- [ ] **hi/mr `label.camera_permission_denied`**: machine drafts. Check that "सेटिंग्स" / "सेटिंग्ज" is the word users see on their phone, that the sentence reads as a calm "turn on camera access" instruction (no blame), and that the two fallbacks (choose a photo, enter manually) match the `label.choose_file` and `label.enter_manually` wording.

## Plan 5 Task 4 (consents API)
- [ ] **hi/mr `error.consent_version_mismatch`**: machine drafts. Check that it reads as "the consent text changed, please review it again" (calm, no blame) and that the word for "consent" (सहमति in hi, संमती in mr) is the one users know.

## Plan 5 Task 5 (members API)
- [ ] **hi/mr `error.{consent_required,member_limit,primary_member}`**: machine drafts. `consent_required` must read as a calm request to agree to health data processing before saving allergies, conditions, a goal, height or weight (no blame, no implication that the app treats anything). Check "स्वास्थ्य डेटा" / "आरोग्य डेटा" and the health-field words (लंबाई/उंची, वज़न/वजन, लक्ष्य/उद्दिष्ट). `primary_member` means "your own (account holder) profile can't be removed"; check that "प्रोफ़ाइल" / "प्रोफाइल" is natural.

## Plan 5 Wave A safety fixes (Ruling P7: custom ingredient alerts)
- [ ] **hi/mr `reason.custom_alert`, `reason.custom_alert_unknown`, `reason_variant.custom_alert_flag_only`**: machine drafts. Each must read as a calm note that the member asked to be told about these ingredients, never as a warning that the food is harmful. `custom_alert_unknown` must make clear that the ingredients could not be read, so the check could not be done; it is NOT a statement that the ingredient is absent. Check "अलर्ट चुना था" (hi) and "अलर्ट निवडला होता" (mr); a plainer phrase may read better. `{alerts}` is a joined list of `alert.*` labels: check the sentence with one item and with five.
- [ ] **hi/mr `alert.*`** (`palm_oil`, `maida`, `added_sugar`, `artificial_sweetener`, `msg`): machine drafts, interpolated mid-sentence. Check "कृत्रिम स्वीटनर" (hi) and "कृत्रिम स्वीटनर (गोडवा)" (mr), "एमएसजी" for MSG, and keep `added_sugar` consistent with the open "अतिरिक्त चीनी" / "शर्करा" item above.

## Plan 5 Task 8 (members, consent, explanation screens; alert copy rewrite)
- [ ] **hi/mr `reason.custom_alert`, `reason.custom_alert_unknown`, `reason_variant.custom_alert_flag_only` (rewritten)**: machine drafts. `custom_alert` now names the alert through its `alert.*` label, then the matched ingredients ("इसमें {alert} है: {ingredients}।" / "यात {alert} आहे: {ingredients}."). None of the three says "you asked": a family manager may have set the alert for someone else. `custom_alert_unknown` must cover both "no ingredient list at all" and "a list that could not be read reliably", and must not imply the ingredient is absent. `custom_alert_flag_only` says "sweeteners" (स्वीटनर / स्वीटनर (गोडवा)), not "artificial sweeteners": the product-data flag also covers stevia and polyols.
- [ ] **hi/mr `verdict.for_member`, `verdict.for_you`**: machine drafts for the card headline ("{name} के लिए {status}" / "{name} साठी {status}"). `{status}` is a `verdict.status.*` label (for example "लेबल साफ़ नहीं"). Check the word order with each status, and that "आपके लिए" / "तुमच्यासाठी" reads naturally.
- [ ] **hi/mr `members.*`** (`title`, `add`, `edit`, `remove`, `remove_confirm`, `you_badge`, `saved`, `consent_withdrawn_notice`, `form.*`, `relation.*`, `sex.*`, `goal.*`): machine drafts. Height is "ऊँचाई" (hi) and "उंची" (mr). `consent_withdrawn_notice` must say plainly that saved allergies and conditions are still used for checks. `form.clear_allergies_confirm` gates removing every allergy for a member: it must read as a deliberate confirmation, not a routine prompt. Check `relation.parent` ("माता-पिता" / "आई-वडील") as a single-person label, and `goal.healthy_eating` ("बेहतर खाना" / "चांगला आहार"): it must not sound like a medical goal. mr `remove_confirm` uses the respectful "यांना".
- [ ] **hi/mr `consent.*`** (`health_data`, `ai_processing`, `terms` `title`/`body`; `agree`, `decline`, `withdraw`, `granted`, `not_granted`): machine drafts, and legal text. `health_data.body` must keep "information, not medical advice" (यह जानकारी है, चिकित्सा सलाह नहीं / ही माहिती आहे, वैद्यकीय सल्ला नाही). `ai_processing.body` must keep all three facts: no names are sent, the AI service is processed in India, and the AI never decides a result. Legal or product sign-off on the English body text is also needed before release.
- [ ] **hi/mr `explanation.*`** (`title`, `ai_note`, `tips_title`): machine drafts. `ai_note` must say that AI wrote it and that it never changes a result.
- [ ] **hi `error.consent_required`**: height changed from "लंबाई" to "ऊँचाई" (Ruling P8.5). Review it with the rest of the file.

## Plan 5 safety should-fixes (allergen and alert copy)
- [ ] **hi/mr `reason.allergen_unrecognised` (rewritten)**: machine drafts. Meaning: "We can only search the label for the exact word "{allergen}". Check the ingredients yourself." It must read as a calm limit of the search, not an error, so a parent does not delete the allergy to make it go away. hi: "हम लेबल पर केवल "{allergen}" शब्द ही खोज सकते हैं। सामग्री खुद भी जाँच लें।" mr: "आम्ही लेबलवर फक्त "{allergen}" हा नेमका शब्द शोधू शकतो. घटक स्वतः तपासा." Check "सामग्री" (hi) vs "घटक" (mr) for ingredients, matching the rest of the file.
- [ ] **hi/mr `members.form.custom_alerts_help` (rewritten)**: machine drafts. Meaning: "We point these out when we find them on the label." hi: "लेबल पर ये मिलने पर हम इन्हें बताएँगे।" mr: "लेबलवर हे आढळल्यास आम्ही ते दाखवू."


## Web design pass (app shell, landing, placeholders)
- [ ] **hi/mr `landing.*`** (`eyebrow`, `hero_title`, `hero_body`, `cta_start`, `how_title`, `step1_*`, `step2_*`, `step3_*`, `meta_title`, `meta_description`): machine drafts. The hero is the public value proposition and the page title in search results: check that it reads naturally and stays informational ("सही है या नहीं" / "योग्य आहे का"), never a promise about health. `meta_description` must keep the "information, not medical advice" wording. Check "पैकेटबंद खाना" (hi) and "पॅकबंद अन्न" (mr) for "packaged food".
- [ ] **hi/mr `nav.*`, `history.*`, `family.*`, `profile.*`, `footer.tagline`**: machine drafts. Tab labels must be short (they sit under icons in a bottom bar). Check "होम" vs "मुख्य पृष्ठ", and "परिवार" / "कुटुंब".
- [ ] **hi/mr `common.{go_home,coming_soon,skip_to_content}`, `auth.{subtitle,or}`, `home.{subtitle,scan_body,label_body,manual_body}`, `scan.{subtitle,label_hint}`, `result.members_title`, `product.not_found_body`, `common.not_found_body`**: machine drafts. Check the tone (calm, no blame).
- `language.{en,hi,mr}` are endonyms ("English", "हिन्दी", "मराठी") and are deliberately the same in all three files.
- [ ] **hi/mr `alert.*`** (`palm_oil`, `maida`, `added_sugar`, `artificial_sweetener`, `msg`): machine drafts, interpolated mid-sentence.

## Android design pass (app shell and restyled screens)
- [ ] **hi/mr `nav.*`** (`home`, `scan`, `history`, `family`, `profile`): machine drafts for the bottom navigation labels. They must be short (one word fits under an icon). Check "होम" (a loanword) against "मुखपृष्ठ", and "प्रोफ़ाइल" / "प्रोफाइल".
- [ ] **hi/mr `common.coming_soon`, `common.error_title`**: machine drafts. "जल्द आ रहा है" / "लवकरच येत आहे" should read as a friendly label, not a promise with a date.
- [ ] **hi/mr `auth.tagline`, `auth.or`**: machine drafts. The tagline must stay informational ("know if it suits"), never a health promise. Check "पैकेज्ड खाना" (hi) and "पॅकबंद अन्न" (mr).
- [ ] **hi/mr `home.{welcome_no_name,subtitle,scan_body,label_title,label_body,recent_title,recent_empty_title,recent_empty_body}`**: machine drafts. `label_title` repeats `label.title` on purpose (same action). Check that "पोषण लेबल" / "पोषण लेबल" is what users call the nutrition table on the pack.
- [ ] **hi/mr `history.*`, `family.*`, `profile.*`** (`title`, `coming_soon_title`, `coming_soon_body`): machine drafts. `family.coming_soon_body` mentions age, allergies and diet: keep it informational, no claim that the app manages a condition.
- [ ] **hi/mr `result.{family_title,nutrition_title,not_on_label}`**: machine drafts. `not_on_label` must read as "the pack does not print this value", not "zero". Keep "100 ग्राम/मि.ली." / "100 ग्रॅम/मि.ली." consistent with the reason strings.
- [ ] **hi/mr `confirm.{section_product,section_nutrition,section_allergens,section_pack}`**: machine drafts for the confirm-screen group titles. Check "एलर्जी कारक" (hi) and "ॲलर्जी घटक" (mr) for "Allergens", and "तालिका" / "तक्ता" for the nutrition table. Check "कृत्रिम स्वीटनर" (hi) and "कृत्रिम स्वीटनर (गोडवा)" (mr), "एमएसजी" for MSG, and keep `added_sugar` consistent with the open "अतिरिक्त चीनी" / "शर्करा" item above.

## Android family members and consent (Plan 5 Task 9)
- [ ] **hi/mr `members.form.remove_allergy_confirm`**: machine draft. It warns that a removed allergy is no longer flagged on products, so it must read as a clear, calm warning. Integration (wave 2): both clients now share one string; see the integration section below.
- [ ] **hi/mr `members.born_in`, `members.form.{name_required,birth_year_invalid,number_range,allergen_length,allergen_limit}`**: machine drafts for form labels and validation. Numbers stay in Latin digits.
- [ ] **hi/mr `consent.optional_ai_note`**: machine draft. It must say the AI consent is optional and that results are the same without it (the AI never decides).
- [ ] **hi/mr `profile.consents_title`**: machine draft ("गोपनीयता और सहमति" / "गोपनीयता आणि संमती").

## Plan 5 Task 11 (web members form, consent dialog, profile consent)
- [ ] **hi/mr `members.form.{not_set,name_invalid,relation_required,birth_year_invalid,height_invalid,weight_invalid,allergen_invalid,allergen_limit,remove_allergy}`, `members.{born,limit_reached}`**: machine drafts for form errors and list lines. Check that the error lines read as a calm instruction, not blame.
- [ ] **hi/mr `members.form.remove_allergy_confirm`**: machine draft, allergy safety copy. It must say plainly that products with this allergen will no longer be flagged for this person. `{allergen}` comes after a colon so the sentence does not agree with the interpolated noun's gender.
- [ ] **hi/mr `consent.{ai_optional,required_note}`, `profile.{privacy_title,give_consent}`**: machine drafts. `ai_optional` must make clear that every result still appears without AI; only the explanation is missing.

## Integration wave 2 (Plan 5 Android and web merge)
- [ ] **hi/mr `members.form.remove_allergy_confirm`**: one string for both clients, with `{name}` and `{allergen}`. Integration machine draft. `{allergen}` follows a colon so the sentence does not agree with the noun's gender. It must say plainly that products with this allergen will no longer be flagged for this person.
- [ ] **Deduped keys**: `members.born_in` became `members.born`, `consent.optional_ai_note` became `consent.ai_optional`, `profile.consents_title` became `profile.privacy_title`. The web texts were kept; the Android drafts above for the removed keys no longer apply.
- [ ] **hi/mr `reason.custom_alert_unknown`**: integration machine draft for "These alerts couldn't be checked: {alerts}." It no longer blames the ingredient list (the alert can be unchecked for other reasons). `{alerts}` follows a colon so the sentence does not agree with the list.

## Plan 6 Task 3 (meal logging API)
- [ ] **hi/mr `error.{portion_required,serving_size_unknown,eaten_at_out_of_range,meal_not_found}`**: machine drafts. Check "सर्विंग" / "सर्व्हिंग" and "ग्राम" / "ग्रॅम", and that "खाने की एंट्री" / "खाण्याची नोंद" reads naturally for "food log".

## Plan 6 Task 7 (log, history, summaries, alternatives, search, compare, share)
- [ ] **hi/mr `meals.*`, `history.*`**: machine drafts. Check "दर्ज करें" / "नोंदवा" for "log", that `meals.online_only` clearly says web logging needs the internet and nothing is saved offline, and that `meals.queued_offline` reads as reassurance, not an error.
- [ ] **hi/mr `summary.*`**: machine drafts. `summary.incomplete` must say the real total may be HIGHER (some labels lack the value), never that the total is fine. `summary.limits_note` must read as "pending a clinician's review" ("चिकित्सक की समीक्षा" / "डॉक्टरांच्या पुनरावलोकनात"). `summary.sugar_note` must explain that label sugars include natural sugars. Check "शर्करा" vs "चीनी" (hi) and "साखर" (mr) against the open added-sugar item above.
- [ ] **hi/mr `alternatives.*`, `search.*`, `compare.*`**: machine drafts. "न्यूट्री-स्कोर" / "न्यूट्री-स्कोअर" must stay consistent with `result.grade`; "calculated by SmartNutri" must never read as an official or FSSAI rating. Check "संतृप्त वसा" / "संपृक्त चरबी" and "फ़ाइबर" / "तंतू".
- [ ] **hi/mr `share.*`**: machine drafts, and the exact strings in `packages/test-fixtures/share/` are generated from them (regenerate with `scripts/export_meal_fixtures.py --write` after any change). Check that `share.result.text` and `share.weekly` read naturally as a WhatsApp message, the end punctuation ("।" in hi, "." in mr) after `{members}`, and the relation labels used when a member has no name (`मैं`/`मी`, `माता/पिता`/`आई/वडील`, `जीवनसाथी`/`जोडीदार`). They must never mention health.

## Plan 7 Task 3 (voice answers and the rule-based fallback)
- [ ] **hi/mr `verdict.spoken.*` (spoken verdict sentences; kept in the server-only `verdict` namespace on web)** (`ok`, `caution`, `unknown`, `avoid`): machine drafts. These are spoken first in every voice answer, so they are health wording: each must state the engine status plainly and never soften it. `unknown` must make clear the label could not be read, so nothing can be said (never "probably fine"). Check "इस सदस्य के लिए" / "या सदस्यासाठी" sounds natural when spoken, and that `caution` ("सावधानी रखें" / "काळजी घ्या") is not read as "avoid".
- [ ] **hi/mr `voice.word_safe`**: "सुरक्षित" in both. This is the word the verdict lock rejects in LLM answers. Add any other common spoken word for "safe" (for example a Hinglish "सेफ") if users would say it.
- [ ] **hi/mr `error.{audio_too_long,audio_too_large,audio_unsupported,voice_not_understood,ai_unavailable}`** (Plan 7 Task 4): machine drafts. Calm, no blame. `voice_not_understood` must read as "we could not hear a question; hold the button and speak clearly". `ai_unavailable` is shown for every voice outage (speech, AI or storage).
- [ ] **hi/mr `voice.*` UI strings** (Plan 7 Task 7: `button_hold`, `recording`, `thinking`, `playing`, `mic_denied`, `unsupported_browser`, `too_long`, `not_understood`, `rate_limited`, `ai_unavailable`): machine drafts. Short button and status labels; check they fit a button and sound natural.
- [ ] **hi/mr `explanation.{title,source_fallback_note}`**: machine drafts. The fallback note must not suggest the result is less reliable: the verdict always comes from the rules; only the AI wording is missing.
- [ ] **hi/mr `methodology.*`** (intro, pending_review, sources_title, url_unverified, version, and `section.<id>.{title,description}` for all 11 sections): machine drafts and **health wording**. Check that nothing reads as a medical claim, that `nutriscore_2023` keeps "calculated by SmartNutri, not an FSSAI rating", that `allergens` keeps "unclear, never OK", and that `pending_review` clearly says a clinician has not reviewed the values yet. "हम कैसे जाँचते हैं" / "आम्ही कसे तपासतो" render "How we score"; check whether "स्कोर" wording is better.
- [ ] **hi/mr `report.*`**: machine drafts. Calm, no blame; `thanks` must not promise a fix or a date.
- [ ] **hi/mr `explanation.fallback_tip.{1,2,3}`**: machine drafts. General tips shown or spoken when the AI explanation is unavailable. Tip 3 must stay a suggestion to ask a doctor or dietitian, never an instruction that implies a diagnosis.
- [ ] **hi/mr `methodology.section.daily_limits.{title,description}`**: integration machine draft (Plan 6 added the `daily_limits` methodology section; Plan 7 requires client strings for every section). Health wording: it must say the comparison can over-warn because labels give total sugar, and must not read as advice to eat more protein.

## Plan 8 Task 2 (account deletion)
- [ ] **hi/mr `error.deletion_incomplete`**: machine drafts. It must read as a calm "deletion did not finish, please try again" and make clear that what was already deleted stays deleted (no hint that data was restored). Check "खाता" (hi) / "खाते" (mr) for account.

## Plan 8 Task 5 (phone OTP hook)
- [ ] **hi/mr `error.phone_otp_disabled`**: machine drafts. Calm "phone sign-in is not available yet, use email or Google"; keep "Google" in Latin script.

## Plan 6 Task 10 (web: log and history)
- [ ] **hi/mr `common.{cancel,close}`, `history.{previous_day,next_day,logged_title}`, `meals.log.{portion,saved_you}`**: machine drafts. Short button and heading labels; check `meals.log.saved_you` ("आपके लिए दर्ज किया गया" / "तुमच्यासाठी नोंदवले") matches `meals.log.saved`.
- [ ] **hi/mr `meals.log.amount_invalid`**: machine draft; `{max}` is 200 (servings) or 5000 (grams), passed in Latin numerals.
- [ ] **hi/mr `summary.total_g`, `summary.week_note`**: machine drafts. Health wording: `week_note` must say the week is compared with the DAILY limit for each day that has something logged (empty days are not counted), and must not read as a weekly allowance.

## Plan 6 Task 11 (web: alternatives, search, compare, share)
- [ ] **hi/mr `share.result.product_only`, `share.result.product_only_ungraded`**: machine drafts, used when the user leaves every member out of a share. They must match `share.result.text` / `share.result.ungraded` exactly, minus the `{members}` sentence (same "calculated by SmartNutri" wording and end punctuation).
- [ ] **hi/mr `share.include`, `share.preview`, `search.hint`**: machine drafts; short labels.

## Plan 8 Task 1 (Android: terms screen and consent routing)
- [ ] **hi/mr `consent.{update_note,needs_update,required_to_continue,updates_banner}`, `common.cancel`, `policy.open_failed`**: machine drafts. `required_to_continue` replaces the health-data text when a scan or check is refused for a missing consent; it must stay neutral ("please review and agree"). (Android now uses the web keys `consent.terms_step.*`, `consent.prompt.*`, `consent.review_agree` and `consent.terms.withdraw_confirm`; see the integration wave 3 note.)

## Plan 8 Task 2 (Android: profile tab and account deletion)
- [ ] **hi/mr `settings.*`** (`language_system`, `about_title`, `account_title`, `delete_button`, `delete_title`, `delete_body`, `delete_confirm_label`, `delete_confirm`) and `goodbye.action`: machine drafts. `delete_body` must list plainly what is erased and say it cannot be undone. **`settings.delete_confirm_word` is "DELETE" in all three languages on purpose** (easy to type on any keyboard); the app compares it ignoring case and spaces. If a reviewer localizes it, keep it a single word that is easy to type.

## Plan 7 Task 9 (Android: how we score)
- [ ] **hi/mr `methodology.{values,based_on}`** (now shared by both clients): machine drafts. `based_on` introduces source document titles (kept in their original language); it must read as "based on", not as an endorsement.

## Plan 7 Task 8 (Android: push-to-talk voice)
- [ ] **hi/mr `voice.replay`**: machine drafts. Short button labels.

## Plan 8 Task 1 (web: terms acceptance and consent routing)
- [ ] **hi/mr `consent.terms_step.*`, `consent.needs_update`, `consent.review_agree`, `consent.prompt.*`, `consent.terms.withdraw_confirm`**: machine drafts. The terms step must read as a clear, voluntary agreement (no pressure). `withdraw_confirm` must say plainly that checking and scanning stop until the user agrees again, and that saved data stays until the account is deleted (it is not erased by withdrawal). Keep "गोपनीयता सूचना" consistent with the privacy page title.

## Plan 8 Task 1 (web: privacy and terms pages, footer)
- [ ] **hi/mr `legal.*`, `footer.links_label`**: machine drafts. `english_only` must say plainly that the policy text is in English only for now (no promise of a date). `draft_notice` must say a lawyer is reviewing the text before launch. "गोपनीयता सूचना" / "उपयोग की शर्तें" (hi) and "गोपनीयता सूचना" / "वापराच्या अटी" (mr) must match `consent.terms_step.read_*`.

## Plan 8 Task 2 (web: profile language and Delete account)
- [ ] **hi/mr `settings.*`, `goodbye.*`**: machine drafts. `delete_body` must list plainly what is erased and say it cannot be undone; `goodbye.body` must not suggest anything was kept. `settings.delete_confirm_word` is "DELETE" in every language for now (typed in Latin script); decide with Android whether hi/mr should use a Devanagari word instead (the web compares case-insensitively).

## Plan 7 Task 11 (web: How we score page)
- [ ] **hi/mr `methodology.{meta_description,values,based_on,unavailable}`**: machine drafts. `meta_description` is the search-result snippet: it must keep "information, not medical advice" and make no health claim.

## Plan 7 Task 11 (web: Report a problem)
- [ ] **hi/mr `report.{reason_label,note_hint}`**: machine drafts. `note_hint` must clearly ask people not to type personal or health details into the free-text note.

## Plan 7 Task 10 (web: push-to-talk voice)
- [ ] **hi/mr `voice.{title,hint,elapsed,no_mic,you_asked,answer_title}`**: machine drafts. `hint` names the Space key (keep "Space" in Latin script). `you_asked` shows the transcript back; check it reads naturally with a quoted question.

## Integration wave 3 (Plans 6–8 clients merged)
- [ ] **hi/mr `consent.needs_update`**: Android and web drafted different hi/mr text for the same key; the web drafts were kept ("अपडेट हुआ है, कृपया देखें" / "अपडेट झाले आहे, कृपया पाहा").
- [ ] **hi/mr `settings.delete_title`, `settings.delete_body`, mr `settings.delete_confirm_label`**: both clients drafted these; the web drafts were kept. `delete_title` is now the section heading ("Delete account"); the Android dialog uses `settings.delete_dialog_title`.
- Keys removed as duplicates (callers moved): `consent.{screen_title,screen_intro,review,withdraw_terms_confirm}`, `settings.{goodbye_title,goodbye_body,delete_cancel}`, `methodology.{values_title,section_sources}`, `policy.{privacy,terms}`, `report.{cancel,close}`, `voice.close`. `settings.goodbye_action` moved to `goodbye.action` (text unchanged).

## Integration wave 3: SH1 (share defaults to product and grade)
- [ ] **hi/mr `share.privacy_note`, `share.include`**: new machine drafts. `privacy_note` must say only the product and its grade are shared, plus the result of anyone the user ticks; `include` must read as optional ("add a person's result").
- [ ] **hi/mr `share.result.*`, `share.weekly`, `share.link`**: the old texts with the trailing "Checked with SmartNutri: {url}" sentence moved into the new `share.link` key (text unchanged), and a full stop (। in hi) added where the sentence now ends. Check the punctuation reads naturally.

## Final fix batch (API errors)
- [ ] **hi/mr `error.payload_too_large`**: machine drafts. Shown when a request body is over the server cap (I2); generic, no blame.
- [ ] **hi/mr `error.search_query_too_short`**: machine drafts (I4, server minimum 3 letters). Keep the wording close to `search.too_short`.
- [ ] **hi/mr `summary.no_protein_target`**: machine drafts of the new neutral copy (F4). The old text asked for a weight, but children and members of unknown age get no target even with one; it must not hint that something is missing or wrong.

## Final fix batch (I4 search, m7 permissions)
- [ ] **hi/mr `search.too_short`**: the minimum went from 2 to 3 letters (I4); only the number changed in the drafts.
- [ ] **hi/mr `common.open_settings`**: machine drafts for the "Open settings" action shown when the microphone or camera permission is permanently denied (m7). "सेटिंग्स" (hi) and "सेटिंग्ज" (mr) match the existing permission messages.

## Search degraded note (follow-up a)
- [ ] **hi/mr `search.off_degraded`**: machine drafts. A small note under search results when the product-database search budget is spent and only SmartNutri products are shown ("more results will be added later"). Neutral, no blame.

## Plan 9 Tasks 1-2 (API errors: user types)
- [ ] **hi/mr `error.user_type_not_selected`, `error.follow_up_without_type`, `error.user_types_not_found`**: machine drafts. Neutral, no blame; they must not name a health type or condition.

## Plan 9 Task 3 (build muscle goal)
- [ ] **hi/mr `condition.build_muscle`, `members.goal.build_muscle`, `methodology.section.build_muscle.*`**: machine drafts ("मांसपेशियाँ बनाना" / "स्नायू बळकट करणे"). The description must stay informational: the daily protein figure is a guide, never "you need", and the kidney sentence must read as "ask your doctor", not as advice.

## Plan 9 Task 4 (protein and whey claims)
- [ ] **hi/mr `claim.protein_amount`, `claim.whey_only`, `claim.whey_protein`, `claim_reason.below_claimed`, `claim_reason.other_protein_source`, `claim_reason.whey_not_listed`, `nutrient.serving_size_g`**: machine drafts. "व्हे" is a transliteration of whey; check it is understood (or whether "व्हे (दूध से बना प्रोटीन)" is clearer). `below_claimed` starts with a `{basis, select}` phrase in hi/mr: check both branches. The tone must be factual (the table shows less than the claim), never "fake" or "cheating".

## Plan 9 Tasks 6 and 7 (protein sort, supplements)
- [ ] **hi/mr `reason.supplement_child`, `reason.supplement_infant`, `nutriscore.not_scored_supplement`, `confirm.category_option.supplement`, `alternatives.reason.source_supplement`, `alternatives.reason.source_protein_unknown`, `methodology.section.supplements.*`**: machine drafts. "सप्लीमेंट" / "सप्लिमेंट" are transliterations; check they are understood. The supplement reasons must stay "not recommended … check with your doctor", never a diagnosis or a dose. The confirm option must read as the user describing the pack (protein powder, whey, health supplement), not as a recommendation.

## Label accuracy v2
- [ ] **hi/mr `warning.fat_parts_mismatch`**: machine drafts. Shown when saturated plus trans fat is more than total fat; the user must tick the fat values. "संतृप्त"/"संपृक्त" should match `nutrient.sat_fat`.
- [ ] **hi/mr `warning.decimal_shift`**: machine drafts. "The decimal point may have been misread" (for example 50 instead of 5.0). Check that "दशमलव बिंदु" (hi) and "दशांश चिन्ह" (mr) are understood.
- [ ] **hi/mr `warning.column_mismatch`**: machine drafts. Shown next to one nutrient when its per 100 g and per-serving values disagree once the serving size is applied. Check "सर्विंग साइज़" (hi) and "सर्व्हिंग आकार" (mr) against `confirm.serving_size`.
- [ ] **hi/mr `error.image_quality_low`, `image_quality.{blur,glare,too_small}`**: machine drafts. Shown when a label photo is clearly unreadable and no extraction was tried (a retake prompt with a concrete fix). Keep it blame-free; check "धुंधली"/"धूसर" for blurred and "फ़्लैश"/"फ्लॅश" spellings.

## Plan 9 Task 8 (user types, focused modes, protein guide)
All hi/mr strings below are machine drafts and need a native reader. Safe words and health wording first.
- [ ] **hi/mr `user_types.*`** (title, 6 tiles, follow-ups, `not_covered`, `consent_note`, `prefill.*`): the health tile names diabetes, prediabetes, PCOS and BP. `consent_note` and `prefill.body` must say plainly that nothing is added unless the user confirms. `not_covered.body` must say results do not take thyroid, cholesterol, kidney disease or pregnancy into account. `prefill.goal_conflict` asks the user to choose ONE goal.
- [ ] **hi/mr `modes.*`, `nav.{protein,compare,search,more,how_we_score}`**: "मोड" / "मोड", "और" / "अधिक" for "More". `modes.same_checks` must say scan, results and allergy checks are identical in every mode.
- [ ] **hi/mr `home.cards.*`**: `allergy_check.unknown_note` and `unknown_explainer.body` must say that unknown means "could not check" and is never shown as safe. `claims_tip` / `protein_claims_tip` must say we CHECK claims, not that they are true. `weekly_family.body` is a count only (`{count}`).
- [ ] **hi/mr `protein.*`**: `guide` ends with "Information, not medical advice". `kidney_note` says to ask a doctor before eating more protein; it must not read as advice to eat more or less. `price_note` must say the price is never saved. Check "प्रोटीन" (hi) vs "प्रथिने" (mr), "स्कूप", and "सर्विंग" / "सर्व्हिंग" against the existing `summary.*` choices.
- [ ] **hi/mr `goal.*`**: `build_muscle` "मांसपेशियाँ बनाना" / "स्नायू वाढवणे". Informational only, no promise of results.
- [ ] **hi/mr `category.supplement`, `report.{sweeteners,caffeine}`, `image_quality.{title,hint_generic}`**: machine drafts. `report.sweeteners` and `report.caffeine` are plain facts from the ingredient list, not a warning level.
- Already present from earlier tasks and NOT re-added here (check they are on the review list above): `reason.supplement_{child,infant}`, `nutriscore.not_scored_supplement`, `claim.{protein_amount,whey_only,whey_protein}`, `claim_reason.{below_claimed,other_protein_source,whey_not_listed}`, `alternatives.reason.source_{supplement,protein_unknown}`, `warning.{fat_parts_mismatch,decimal_shift,column_mismatch}`, `image_quality.{blur,glare,too_small}` (the retake hint per `image_quality_low` `details.reasons`), `error.{user_type_not_selected,follow_up_without_type,user_types_not_found}`, `confirm.category_option.supplement`.
## Engine fixes EF1-EF3 (real-data experiments)
- [ ] **hi/mr `confirm.category_option.fat`**: machine drafts, now "Oil, fat, nuts or seeds" (the Nutri-Score 2023 fats, oils, nuts and seeds group: oils, ghee, butter, cream, nuts, peanut butter, oilseeds). "नट्स" is a transliteration (not "मेवे", which also means dried fruit); check it is understood. "बीज" / "बिया" must read as oilseeds (sunflower, pumpkin, flax), not grains or pulses.
- [ ] **hi/mr `warning.sodium_unit_suspect`**: machine drafts. Shown when a label prints sodium only (no salt) and the value read as mg is implausibly low for the product, most likely a "g" value (0.4 g read as 0.4 mg). The user then picks mg or g. It must read as "check the unit on the pack", never as "this food is low in sodium". Units mg and g stay as written.
## P9 safety review fixes
- [ ] **hi/mr `claim_reason.basis_unknown`**: machine drafts. Shown when a protein-amount claim does not say per 100 g or per serving (or names a bar or pack that may hold more than one serving). Neutral: the claim cannot be checked, never "wrong".
- [ ] **hi/mr `members.goal.build_muscle_adults_only`**: machine drafts. Shown when "build muscle" is picked for a member under 18 (the API answers 422 `body.goal`). Neutral and factual; it must not suggest any protein amount or product for the child.
- [ ] **hi/mr `confirm.category_suggestion.supplement`**: machine drafts. A hint on the confirm screen when the ingredients name whey or a protein isolate/concentrate, or protein is at least 50 g per 100 g. It must read as "may be", never as a recommendation; "सप्लीमेंट"/"सप्लिमेंट" should match `confirm.category_option.supplement`.
- [ ] **hi/mr `methodology.section.{build_muscle,weight_loss,supplements}.description`** (amended): machine drafts of the added sentences (protein notes for adults 18+ only; build muscle can't be set under 18; the supplement question on the confirm screen and the under-18 protein-sort exclusion). Keep "प्रोटीन आइसोलेट"/"प्रोटीन आयसोलेट" understandable.

## Plan 9 web (T12 to T14)
- [ ] **hi/mr `user_types.prefill.goal_neither`**: machine drafts. The third option in the goal-conflict radio list ("Neither (keep my current goal)"); it must read as keeping the goal unchanged, not as removing it.
- [ ] **hi/mr `search.sort_label`, `search.sort_relevance`**: machine drafts. The sort control on search and alternatives ("Sort": "Best match" / "Higher protein").
- Removed at P9 integration: `members.form.build_muscle_adult_only` (both clients use `members.goal.build_muscle_adults_only`).

## Voice audio not stored (ADR 0020)
- [ ] **hi/mr `settings.delete_body`**: machine edit. "Voice answers" was removed from the list of what account deletion erases, because voice answers are no longer stored. mr: the verb now agrees with "फोटो" ("कायमचे हटवले जातील"); check it reads naturally.

## Web QA fixes (2026-11-04)
- [ ] **hi/mr `meals.log.cta_for`, `voice.button_hold_for`**: machine drafts. Screen-reader names only ("I ate this, {name}", "Hold to ask, {name}"), so each member's button is distinct; the visible text stays `meals.log.cta` / `voice.button_hold`.

## Plan 10 (Food Diary slice 1: daily guide, hidden numbers, protein basis)
All of these are machine drafts in hi and mr. They sit beside health numbers, so tone matters most: information, never a judgement, never "you need", and no support contact (Q14).
- [ ] **hi/mr `targets.flag.*`** (tone, never judging): `rate_capped`, `deficit_capped`, `taper_active`, `goal_weight_reached`, `floor_applied`, `floor_applied_hidden`, `floor_limits_deficit`, `protein_capped`, `carbs_below_reference`, `average_sex_reference`, `outside_equation_age_range`, `underweight_maintenance`. They say what the guide did and that a doctor or dietitian can advise. `floor_applied_hidden` must read the same as `floor_applied` without a number.
- [ ] **hi/mr `targets.pregnancy.paused`** (and `targets.pregnancy.{question,yes,no,prefer_not}`): the question asks about pregnancy or breastfeeding; "Prefer not to say" pauses the guide as "yes" does. Hindi uses the feminine forms for the reader; check that is acceptable for a general audience.
- [ ] **hi/mr `targets.rate_option`**: plural and number formatting ("About {kg} kg a week ({pct}% of body weight)"); confirm word order and that `{kg}` and `{pct}` read naturally with the client's number formatting.
- [ ] **hi/mr `targets.how.*`, `targets.how.floor`**: the "how we got this" lines. Check "लीन मास" / "लीन मास" (lean mass), "समायोजित वज़न" / "समायोजित वजन" (adjusted weight) and "किलोकैलोरी" / "किलोकॅलरी" (kcal) are understood.
- [ ] **hi/mr `targets.activity.*` and `*_hint`**, **`targets.direction.*`**, **`targets.sex_reference.*`**, **`targets.step.*`**, **`targets.intro.*`**, **`targets.body_fat.*`**, **`targets.unusual_confirm`**, **`targets.save`**, **`targets.target_weight*`**, **`targets.needs_body_data`**: machine drafts of the guide setup screens. `{fields}` is a list of field names made by the client.
- [ ] **hi/mr `diary.disclaimer`, `diary.targets_consent`, `diary.eye.{hide,show}`, `diary.hidden_numbers`, `diary.of_target`, `diary.incomplete`**: machine drafts. `diary.of_target` ("{eaten} of {target}") needs the word order checked.
- [ ] **hi/mr `settings.diary.*`**, **`home.cards.today_targets.title`**, **`protein.guide_lean`**, **`protein.guide_adjusted`**, **`methodology.section.energy_targets.{title,description}`**: machine drafts. "Information, not medical advice" must stay in the protein guide lines.
- [ ] **hi/mr `error.{goal_not_allowed_minor, goal_not_allowed_underweight, target_weight_too_low, rate_not_allowed, fat_pct_out_of_range, adaptive_not_enabled, body_fat_out_of_range, diary_member_not_enabled, date_in_future, goal_settings_not_found}`**: machine drafts. `goal_not_allowed_underweight` is gentle by design (it offers keeping a steady weight).

### Plan 10 fix round 1 (safety review)
- [ ] **hi/mr `targets.flag.carbs_below_reference_hidden`** (new): the same message as `carbs_below_reference` without the 130 g figure; the client shows it when macros are hidden.
- [ ] **hi/mr `targets.flag.rate_capped`** (reworded): "nearest available option" replaces "safest option" (neutral, no safety claim). Check it reads as neutral.
- [ ] **hi/mr `targets.field.{height,weight,birth_year,sex,activity,body_fat}`** (new): plain field names for the "needs data" and "please check" messages. No units and no "(optional)".

- `targets.rate_option_pct` (hi, mr): pace shown as % only when all numbers are hidden. Machine draft.

## Plan 11 (Food Diary slice 2: the diary day, quick add, copy)
All of these are machine drafts in hi and mr. The diary sits beside health numbers, so the tone is neutral: information, never a judgement ("over" is a plain fact, not a warning), no streaks, no "good day" labels.
- [ ] **hi/mr `diary.copied`, `diary.week.average`** (plural forms): `{count, plural, one {...} other {...}}` and the "average over {days} logged days" sentence. Check the singular and plural wording reads naturally, and that `#` sits where a Hindi or Marathi speaker expects the number.
- [ ] **hi/mr `diary.over`** (tone): "{value} over" is a plain fact about the day's number, not a warning. Check "ज़्यादा" / "जास्त" does not read as scolding. Same for `diary.left`.
- [ ] **hi/mr `diary.servings_line`**: "{servings, plural, one {# serving} other {# servings}} · {grams} g". Hindi and Marathi use one form for both; check "सर्विंग" / "सर्व्हिंग" is the word people use.
- [ ] **hi/mr `diary.slot.{breakfast,lunch,snack,dinner}`**: the default meal names (a user can rename them). Check "दोपहर का खाना" / "दुपारचे जेवण" and "रात का खाना" / "रात्रीचे जेवण" are what families say, and that "स्नैक्स" / "स्नॅक्स" is understood.
- [ ] **hi/mr `diary.week.at_least`, `diary.view.day`, `diary.slots.manage`, `diary.slots.removed`**: "At least {value}" (a lower bound when a logged day is incomplete), the "Day" segment, "Edit meals" (the claims check bans the word "manage"), and the label for an archived meal slot in history ("Removed meal"). Check each reads naturally.
- [ ] **mr `diary.copied`, `diary.week.average`, `diary.servings_line`** now print the number with a plain `{count}` / `{days}` / `{servings}` inside the plural (not `#`) so it stays a Latin digit. Check the wording still reads well.
- [ ] **hi/mr `diary.mark_partial`, `diary.partial_badge`, `diary.partial_note`**: "partly logged" days are left out of weekly averages. Check the phrasing is clear without sounding like a fault.
- [ ] **hi/mr `diary.week.protein_days`**: "Protein guide reached on {met} of {days} logged days". Check the word order with two numbers.
- [ ] **hi/mr `diary.quick_add.*`, `diary.quick_add_name`, `diary.quick_badge`, `foods.blank_is_unknown`, `foods.quick_add`**: quick-add form labels. "Blank is never counted as 0" must stay clear: an empty field means "unknown".
- [ ] **hi/mr `diary.title`, `diary.today`, `diary.add`, `diary.add_to_slot`, `diary.empty_day`, `diary.copy_*`, `diary.move`, `diary.edit`, `diary.delete`, `diary.delete_confirm`, `diary.waiting_sync`, `diary.prev_day`, `diary.next_day`, `diary.pick_date`, `diary.share_week`, `diary.no_guide`, `diary.remaining`, `diary.consumed`, `nav.diary`, `foods.recent`**: everyday UI words. `diary.add_to_slot` puts a meal name in `{slot}`; check the postposition ("में" / "मध्ये") works with a user-typed meal name.
- [ ] **hi/mr `error.{quick_add_energy_required, copy_source_empty, copy_too_many, date_too_old, meal_slot_not_found, meal_slot_archived, meal_slot_limit_reached, timezone_invalid}`**: error messages. `date_too_old` mentions 30 days (Marathi uses ३०).
- Note: `diary.partial_note` is shorter than the spec draft: it drops "and of learning your energy use" because the energy-learning feature does not ship in this slice. `diary.quick_add.name_label` replaces the plan's `diary.quick_add.name`, which flattens to the same ARB key as `diary.quick_add_name`.
- [ ] **hi/mr `diary.slots.{add,rename,reset_name,name_hint,time_window,time_window_hint,reorder,remove,remove_note,removed_badge,limit,last_active,duplicate,pick_again}`, `settings.diary.meals`, `error.{meal_slot_last_active, meal_slot_label_duplicate}`** (Plan 11 Task 14): meal-management screen copy. `diary.slots.limit` uses `{max}`. Check "भोजन"/"जेवण" is what families call a meal slot, and that "हटाएँ"/"काढा" (remove) does not suggest the logged food is deleted (`remove_note` says it stays).

- `diary.slots.move_up`, `diary.slots.move_down` (hi, mr): accessible names for the meal reorder buttons. Machine draft.
- `diary.slots.time_start`, `diary.slots.time_end` (hi, mr): accessible names for the meal time inputs. Machine draft.

## Plan 12 slice 3 (Food Diary: household units and Indian foods)
All of these are machine drafts in hi and mr.
- [ ] **hi/mr `error.{unit_grams_unknown, unit_not_supported, quantity_out_of_range, food_not_found}`**: error messages. `unit_grams_unknown` says we do not know the grams of a household measure (for example a katori of a food with no density) and offers grams or the user's own value; check it does not read as a fault of the user. "Measure" is "माप" (hi, mr).
- [ ] **hi/mr `unit.*`** (the 17 unit names, ICU plurals; the label always shows the ml beside it through `unit.ml_hint`): check the word people use, and the plural forms. Hindi: कटोरी / कटोरियाँ, रोटी / रोटियाँ, चम्मच, गिलास, पीस, स्लाइस, सर्विंग. Marathi: **वाटी / वाट्या** (katori), चपाती / चपात्या (roti; check "पोळी" is not what families say), चमचा / चमचे, ग्लास, नग (piece), स्लाइस, सर्व्हिंग. The size words (छोटी, मध्यम, बड़ी / लहान, मध्यम, मोठी) match the NIN small, medium and large katori (115, 155 and 360 ml), and "medium" is smaller than the default katori (200 ml), so the ml hint matters. Marathi plurals print the word only (no `#`).
- [ ] **hi/mr `unit.{ml_hint, grams_hint, amount_hint_ml, edit_grams, set_grams, your_value, reset_grams, unknown}`**: "1 {unit} ≈ {grams} g" keeps the "≈" sign: check it reads naturally with the Devanagari word order. `unit.unknown` must not read as a fault of the user.
- [ ] **hi/mr `foods.*`** (`search_placeholder`, `group.{indian,packaged}`, `partial_results`, `no_results`, `kind.{food,dish,product}`, `dish_ingredients`, `review_pending`, `preview_note`, `not_known`, `portion.{title,quantity,save}`) and **`diary.portion_line`, `diary.portion_line_ml`**: everyday UI words. "Dish" is "व्यंजन" / "पदार्थ"; check both. `foods.review_pending` must read as a plain status, not a warning.
- [ ] **hi/mr `attribution.{usda_fdc,smartnutri_recipe}`**: credit lines. Keep "USDA FoodData Central" in Latin script (the data source's name), and check "सार्वजनिक डोमेन" / "public domain" is understood.
- [ ] **hi/mr `methodology.food_data.{title,body}`**: the How we score paragraph on food data and household measures. It cites USDA FoodData Central (kept in English, as a citation) and ICMR-NIN 2024 Annexure I, and says dishes are pending dietitian review. Reworded after safety review (the old text overstated the source): katori sizes follow ICMR-NIN 2024; some cup conversions derive from USDA cup weights and are marked approximate; glass and other values are our reference set pending dietitian review; unknown values stay unknown. Check that "approximate" (अनुमानित / अंदाजे) and "unknown" (अज्ञात) read plainly, that it does not read as a medical claim and that "information, not medical advice" stays.


## Plan 12 slice 4 (Food Diary: custom foods and recipes)
All of these are machine drafts in hi and mr.
- [ ] **hi/mr `error.{custom_food_not_found, custom_food_nutrients_empty, barcode_already_used, recipe_not_found, recipe_ingredient_limit, recipe_weight_invalid, food_retired}`**: error messages. `custom_food_nutrients_empty` asks for the energy, or one of protein, carbs or fat, and must not read as a fault of the user. `food_retired` says a dish is no longer offered and earlier entries are unchanged. `recipe_ingredient_limit` has 1 and 50 (Marathi uses १ and ५०).
- [ ] **hi/mr `recipes.cooked_weight`, `recipes.cooked_weight_tip`**: "cooked weight" is the weight of the whole pot after cooking ("पकने के बाद का वज़न" / "शिजवल्यानंतरचे वजन"). Check the phrase families use, and that the tip reads as a plain suggestion ("weigh the pot after cooking for the best accuracy").
- [ ] **hi/mr `recipes.per_serving`, `recipes.per_100g`, `foods.values_per.{100g,100ml,serving}`**: "per serving" and "values per 100 g" are label words ("प्रति सर्विंग", "प्रति 100 ग्राम के मान"). Check them against how a nutrition label reads in Hindi and Marathi.
- [ ] **hi/mr `recipes.incomplete`** (tentative): "Some ingredients don't show this value, so the real amount may be higher." It sits beside an "at least" figure. Check it is clear that the number shown is a lower bound and does not sound like a warning.
- [ ] **hi/mr `custom_food.*`, `custom_food.field.*`, `foods.{group.mine,kind.custom_food,kind.recipe,new_food,new_recipe,my_foods}`, `recipes.*`**: everyday form words. "Recipe" is "रेसिपी" in both (check "पाककृती" for Marathi); "ingredients" is "सामग्री" (hi) and "साहित्य" (mr); "serving" is the transliterated "सर्विंग" / "सर्व्हिंग". `custom_food.density_hint` mentions katori, cup and glass (वाटी / कटोरी); check it explains a density without jargon. `custom_food.delete_confirm` and `recipes.delete_confirm` say logged meals keep their values.
- `foods.load_more`, `recipes.save`, `recipes.delete` (hi, mr): list paging and recipe actions. Machine draft.

## Plan 12 slice 5 (Food Diary: favourites and saved meals)
All of these are machine drafts in hi and mr.
- [ ] **hi/mr `error.{favourite_not_found, favourite_limit}`**: error messages. `favourite_limit` says up to 200 favourites and asks to remove one (Marathi uses २००).
- [ ] **hi/mr `foods.favourites`, `favourites.{add,remove,added,empty,limit}`**: "Favourites" is "पसंदीदा" (hi) and "आवडते" (mr). Check both are what families say for a starred food, and that the toggle labels ("पसंदीदा में जोड़ें" / "आवडत्यांमध्ये जोडा") read naturally.
- [ ] **hi/mr `favourites.{save_meal,meal_name,log_again}`**: "Save as favourite meal" (a saved copy of one meal's items), the name field label and "Log again". Check "भोजन" / "जेवण" for a saved meal and that "फिर से दर्ज करें" / "पुन्हा नोंदवा" reads as one tap to add the same items again.
- [ ] **hi/mr `favourites.meal_name_hint`**: "Names you type are kept exactly as you type them." The name is user text and is never translated or changed. Check it reads plainly.
- [ ] **hi/mr `favourites.meal_items`**: "{count, plural, one {# item} other {# items}}". Hindi and Marathi use one form for both; Marathi prints `{count}` (not `#`) so the digit stays Latin. Check "आइटम" is the word people use.

## Plan 12 slice 6 (Food Diary: weight log, trend and progress)
All of these are machine drafts in hi and mr.
- [ ] **hi/mr `weight.rapid_loss`**: neutral card shown when the trend falls faster than `{pct}`% a week (the API sends the line, currently 1.5, from `safety.rapid_loss_pct_bw_per_week`; "A slower pace is usually easier to keep up."). Check the tone is calm, gives no instruction to see a doctor and no medical claim, and that the `{pct}` number (Latin digits, a decimal point) reads naturally in both.
- [ ] **hi/mr `weight.rapid_loss_hidden`**: the same neutral card as `weight.rapid_loss` but with no number, shown when the user hides numbers. Check it stays calm, has no digits and no instruction to see a doctor.
- [ ] **hi/mr `weight.{delete_all,delete_all_confirm,delete_all_done}`**: button, confirmation and done message for erasing the whole weight history. Check the confirmation is plain and calm (no shaming, no alarm), says it cannot be undone, and that the profile weight stays.
- [ ] **hi/mr `weight.confirm_unusual`, `weight.confirm_unusual_hidden`, `weight.save_anyway`, `error.weight_needs_confirm`**: asks the user to confirm a weigh-in far from the last one. Check it sounds like a friendly double-check, not a warning or a refusal.
- [ ] **hi/mr `weight.weekly_rate`**: "About {kg} kg a week ({pct}% of body weight)". `{pct}` is a decimal such as 0.7 (Latin digits, a point). Check the word order and "किग्रा" / "किग्रॅ" for kg.
- [ ] **hi/mr `weight.projection`**: "At this pace you'd reach {target} kg around {date}." `{date}` is a formatted date: check the Marathi date reads naturally (month name, Marathi numerals or not).
- [ ] **hi/mr `weight.no_projection.*`**: the five reasons there is no projection (too few weigh-ins, trend moving away, no target, more than a year away, target reached). Check `moving_away` reads as a fact, not a failure.
- [ ] **hi/mr `weight.{title,add,edit,delete,delete_confirm,date,tip_same_time,trend,outlier,empty,check_entry,consent}`**: "वज़न" (hi) / "वजन" (mr) for body weight, "रुझान" / "कल" for trend, and "Left out of the trend" (an unusual weigh-in kept on the chart but not counted). Check "रुझान" / "कल" is what people say for a trend, and that the `weight.consent` sentence reads as a request for permission.
- [ ] **hi/mr `weight.range.{30,90,365}`**: chart ranges (30 days, 90 days, 1 year). Marathi uses Marathi numerals here; check that is consistent with the rest of the app.
- [ ] **hi/mr `targets.how.{weight_trend,weight_latest}`**: "Weight used: {value} kg (your trend)" and "(your latest weigh-in)", shown in "How we got this".
- [ ] **hi/mr `error.{weight_out_of_range,weight_not_found,date_range_too_long}`**: error messages (Marathi uses ४०० and २ ते ३००).
- [ ] **hi/mr `diary.view.progress`**: "Progress" as a third Diary view next to Day and Week ("प्रगति" in both, with a spelling difference). Check it is not read as a medical outcome.

## Beta seat cap
- [ ] **hi/mr `error.beta_full`**: shown when the free beta has no seats left ("SmartNutri's free beta is full right now. Thank you for your interest — please check back soon."). Machine draft. Check "बीटा" / "बीटा" reads naturally for a trial version, and the tone is polite and apologetic, not a refusal.

## UI polish 2026-12-08 (web fixes)
Machine drafts in hi and mr.
- [ ] **hi/mr `diary.meal_menu`**: "Meal options"
- [ ] **hi/mr `diary.add_short`**: "+ Add"
- [ ] **hi/mr `protein.swaps_none_logged`**: "Log something today and we will suggest higher-protein options for it."
- [ ] **hi/mr `methodology.rule.age_from`**: "From age {n}"
- [ ] **hi/mr `methodology.rule.beverage`**: "Beverages"
- [ ] **hi/mr `methodology.rule.food`**: "Food"
- [ ] **hi/mr `methodology.rule.drink`**: "Drink"
- [ ] **hi/mr `methodology.rule.grade`**: "Grade"
- [ ] **hi/mr `methodology.rule.max_points`**: "Maximum points"
- [ ] **hi/mr `methodology.rule.fat`**: "Fat"
- [ ] **hi/mr `methodology.rule.fat_g`**: "Fat (g)"
- [ ] **hi/mr `methodology.rule.sat_fat_g`**: "Saturated fat (g)"
- [ ] **hi/mr `methodology.rule.salt_g`**: "Salt (g)"
- [ ] **hi/mr `methodology.rule.sugars_g`**: "Sugars (g)"
- [ ] **hi/mr `methodology.rule.sugar_g`**: "Sugar (g)"
- [ ] **hi/mr `methodology.rule.contains`**: "Contains"
- [ ] **hi/mr `methodology.rule.possible`**: "May contain"
- [ ] **hi/mr `methodology.rule.exclude`**: "Not counted"
- [ ] **hi/mr `methodology.rule.terms`**: "Ingredient names"
- [ ] **hi/mr `methodology.rule.applies_to`**: "Applies to"
- [ ] **hi/mr `methodology.rule.avoid_sugars_g`**: "Avoid above, sugars (g)"
- [ ] **hi/mr `methodology.rule.avoid_salt_g`**: "Avoid above, salt (g)"
- [ ] **hi/mr `methodology.rule.caution_sugars_g`**: "Caution above, sugars (g)"
- [ ] **hi/mr `methodology.rule.caution_salt_g`**: "Caution above, salt (g)"
- [ ] **hi/mr `methodology.rule.caution_carbs_per_serving_g`**: "Caution above, carbohydrate per serving (g)"
- [ ] **hi/mr `methodology.rule.caution_energy_kcal`**: "Caution above, energy (kcal)"
- [ ] **hi/mr `methodology.rule.caution_nutriscore`**: "Caution at Nutri-Score grades"
- [ ] **hi/mr `methodology.rule.good_protein_g_per_100kcal`**: "Good protein, g per 100 kcal"
- [ ] **hi/mr `methodology.rule.cardio_high_in`**: "Also flagged when high in"
- [ ] **hi/mr `methodology.rule.avoid_pct_of_limit`**: "Avoid above, % of daily limit"
- [ ] **hi/mr `methodology.rule.caution_pct_of_limit`**: "Caution above, % of daily limit"
- [ ] **hi/mr `methodology.rule.free_sugar_daily_limit_g`**: "Daily free-sugar limit by age (g)"
- [ ] **hi/mr `methodology.rule.max_age`**: "Under age"
- [ ] **hi/mr `methodology.rule.child_max_age`**: "Child, under age"
- [ ] **hi/mr `methodology.rule.infant_max_age`**: "Infant, under age"
- [ ] **hi/mr `methodology.rule.child_status`**: "Status for children"
- [ ] **hi/mr `methodology.rule.infant_status`**: "Status for infants"
- [ ] **hi/mr `methodology.rule.sugar_free_max_g`**: "Sugar free, up to (g)"
- [ ] **hi/mr `methodology.rule.low_sugar_max_g`**: "Low sugar, up to (g)"
- [ ] **hi/mr `methodology.rule.low_fat_max_g`**: "Low fat, up to (g)"
- [ ] **hi/mr `methodology.rule.low_sodium_max_mg`**: "Low sodium, up to (mg)"
- [ ] **hi/mr `methodology.rule.source_of_protein_min_energy_pct`**: "Source of protein, at least % of energy"
- [ ] **hi/mr `methodology.rule.high_protein_min_energy_pct`**: "High protein, at least % of energy"
- [ ] **hi/mr `methodology.rule.protein_amount_shortfall_pct`**: "Protein claim shortfall allowed (%)"
- [ ] **hi/mr `methodology.rule.refined_sugar_terms`**: "Refined sugar names"
- [ ] **hi/mr `methodology.rule.unrefined_sugar_excludes`**: "Not counted as refined sugar"
- [ ] **hi/mr `methodology.rule.whey_terms`**: "Whey names"
- [ ] **hi/mr `methodology.rule.other_protein_terms`**: "Other protein names"
- [ ] **hi/mr `methodology.rule.protein_min_age`**: "Protein guide from age"
- [ ] **hi/mr `methodology.rule.suspect_min_protein_g`**: "Protein per 100 g that suggests a supplement"
- [ ] **hi/mr `methodology.rule.suspect_terms`**: "Supplement words"
- [ ] **hi/mr `methodology.rule.suspect_protein_words`**: "Protein words"
- [ ] **hi/mr `methodology.rule.suspect_whole_food_terms`**: "Whole-food words"
- [ ] **hi/mr `methodology.rule.suspect_whole_food_categories`**: "Whole-food categories"
- [ ] **hi/mr `methodology.rule.jain_exclusions`**: "Jain exclusions"
- [ ] **hi/mr `methodology.rule.animal_other`**: "Other animal products"
- [ ] **hi/mr `methodology.rule.dairy`**: "Dairy"
- [ ] **hi/mr `methodology.rule.added_sugar`**: "Added sugar"
- [ ] **hi/mr `methodology.rule.artificial_sweetener`**: "Artificial sweeteners"
- [ ] **hi/mr `methodology.rule.maida`**: "Maida (refined flour)"
- [ ] **hi/mr `methodology.rule.msg`**: "MSG"
- [ ] **hi/mr `methodology.rule.palm_oil`**: "Palm oil"
- [ ] **hi/mr `methodology.rule.adult`**: "Adult"
- [ ] **hi/mr `methodology.rule.infant`**: "Infant"
- [ ] **hi/mr `methodology.rule.child_salt_g_by_min_age`**: "Child salt limit by age (g)"
- [ ] **hi/mr `methodology.rule.child_sugar_g_by_min_age`**: "Child sugar limit by age (g)"
- [ ] **hi/mr `methodology.rule.near_pct`**: "Near the limit, %"
- [ ] **hi/mr `methodology.rule.energy`**: "Energy"
- [ ] **hi/mr `methodology.rule.protein`**: "Protein"
- [ ] **hi/mr `methodology.rule.carbs`**: "Carbohydrate"
- [ ] **hi/mr `methodology.rule.min`**: "Minimum"
- [ ] **hi/mr `methodology.rule.max`**: "Maximum"
- [ ] **hi/mr `methodology.rule.male`**: "Male"
- [ ] **hi/mr `methodology.rule.female`**: "Female"
- [ ] **hi/mr `methodology.rule.average`**: "Average"
- [ ] **hi/mr `methodology.rule.default`**: "Default"
- [ ] **hi/mr `methodology.rule.light`**: "Light activity"
- [ ] **hi/mr `methodology.rule.moderate`**: "Moderate activity"
- [ ] **hi/mr `methodology.rule.sedentary`**: "Mostly sitting"
- [ ] **hi/mr `methodology.rule.very`**: "Very active"
- [ ] **hi/mr `methodology.rule.minors`**: "Under 18"
- [ ] **hi/mr `methodology.rule.weeks`**: "Weeks"
- [ ] **hi/mr `methodology.rule.rounding`**: "Rounding"
- [ ] **hi/mr `common.back`**: "Back"
- [ ] **hi/mr `profile.group.account`**: "Account"
- [ ] **hi/mr `profile.group.preferences`**: "Preferences"
- [ ] **hi/mr `profile.group.privacy`**: "Privacy"
- [ ] **hi/mr `profile.group.danger`**: "Danger zone"

## UI polish 2026-12-08 (web look)
All of these are machine drafts in hi and mr.
- [ ] **hi/mr `result.who_it_suits`**: the heading over the row of per-member status chips on a result ("Who it suits"). Drafted as "किसके लिए कैसा है" / "कोणासाठी कसे आहे" ("how it is for whom") because the row also shows Avoid; check it reads neutrally and not as "who it is safe for".
- [ ] **hi/mr `result.suits_jump`**: screen-reader label of one chip, "{name}: {status}. Go to the result". Check the word order with a status word such as "टालें" / "टाळा".
- [ ] **hi/mr `result.facts_label`, `result.loading_title`**: "Product facts" (the side panel) and "Checking it for your family…" (shown while a result loads). Check the progressive form reads naturally.
- [ ] **hi/mr `home.checking_for`, `home.add_member_short`**: "Checking for" before the row of family names on Home, and the short "Add" chip after them. Check "किसके लिए जाँच" / "कोणासाठी तपासणी" reads as a label, not a question.
- [ ] **hi/mr `home.focus`, `home.focus_change`, `home.focus_change_label`**: "Focus: {mode}" and its "Change" link (opens Profile). "फ़ोकस" / "फोकस" is a loanword; check whether "ध्यान" / "लक्ष" reads better.
- [ ] **hi/mr `home.quick_title`, `home.quick.{log_food,add_member,compare,log_weight}`**: the four Home shortcuts. "झटपट काम" / "झटपट कामे" is a screen-reader heading only; check the action labels fit on two short lines.
- [ ] **hi/mr `home.tips_title`**: "Good to know", heading of the Home tip row.
- [ ] **hi/mr `members.allergy_chip`**: "{allergen} allergy", a chip on a Family row. Check "{allergen} से एलर्जी" / "{allergen} ॲलर्जी" with a typed allergy that is not on our list (shown as typed).
- [ ] **hi/mr `members.incomplete_birth_year`**: a gentle nudge under a member with no year of birth. Check it reads as an invitation, not an error.
- [ ] **hi/mr `members.form.section_about`, `members.form.section_health`**: section headings in the add and edit member form ("About them", "Health and allergies").

## Unverified Open Food Facts ingredients (allergy and strict-diet safety)
Machine drafts in hi and mr. Shown when a product's ingredients come from Open Food Facts and nobody has checked them against the pack with a label scan, for a member with an allergy (`{allergen}`) or a Jain or vegan diet (`{diet}`). The verdict is "Label unclear" (`unknown`).
- [ ] **hi/mr `reason.allergen_ingredients_unverified`**: "These ingredients come from a public database and were not checked against the pack. Check the label for {allergen}." Check it is calm and plain (no alarm), that "सार्वजनिक डेटाबेस" reads naturally, and that the sentence does not agree in gender with `{allergen}` (hi "की जाँच" agrees with जाँच; mr "आहे का" is neutral).
- [ ] **hi/mr `reason.diet_ingredients_unverified`**: the same for a diet ("Check the label to see if it fits the {diet} diet."). `{diet}` is a `diet.*` label (जैन, वीगन).

## UI polish 2026-12-08 (android fixes)
Machine drafts in hi and mr.
- [ ] **hi/mr `compare.slot_a`**: "Product A"
- [ ] **hi/mr `compare.slot_b`**: "Product B"
- [ ] **hi/mr `compare.slot_choose`**: "Choose a product"
- [ ] **hi/mr `compare.slot_change`**: "Change"
- [ ] **hi/mr `compare.pick_both`**: "Choose two products to see them side by side."
- [ ] **hi/mr `diary.add_recent_favourites`**: "Recent and favourites"
- [ ] **hi/mr `confirm.label_photo`**: "Your label photo. Tap to enlarge and check the values against it."
- [ ] **hi/mr `members.form.section_goal_body`**: "Goal and body"
- [ ] **hi/mr `scan.hold_steady`**: "Hold steady"
- [ ] **hi/mr `scan.torch_on`**: "Turn the torch on"
- [ ] **hi/mr `scan.torch_off`**: "Turn the torch off"
- [ ] **hi/mr `common.decrease_amount`**: "Decrease amount"
- [ ] **hi/mr `common.increase_amount`**: "Increase amount"
- [ ] **hi/mr `voice.button_tap_start`**: "Tap to start asking"
- [ ] **hi/mr `voice.button_tap_stop`**: "Tap to stop and send"

## UI polish 2026-12-08 (android look)
All of these are machine drafts in hi and mr.
- [ ] **hi/mr `nav.you_and_more`**: the last tab of the Android app, which holds the account, every feature and the settings ("आप और बाकी" / "तुम्ही आणि इतर"). Check it reads as "you, and everything else", fits a tab label, and is not read as "you and others" (people).
- [ ] **hi/mr `home.{hero_title,hero_body,scan_barcode,label_photo}`**: the Home hero, "Is this food right for us?" with two buttons. Check the question sounds natural for a family ("हमारे लिए" / "आपल्यासाठी") and makes no medical claim.
- [ ] **hi/mr `home.checking_for`**: sits before the member chips on Home ("किसके लिए जाँच" / "कोणासाठी तपासणी", shared with the web). The quick actions and the Add chip reuse the web's `home.quick_title`, `home.quick.*` and `home.add_member_short`.
- [ ] **hi/mr `profile.hub.{features,quick_add,settings,consents,consents_body,privacy_terms}`**: section and tile labels on "You & more".
- [ ] **hi/mr `result.{more_actions,product_photo}`**: the overflow-menu tooltip and the product photo's spoken label. Check the Marathi "{name} चा फोटो" (the particle does not agree with every name). The per-member chips reuse the web's `result.who_it_suits` and `result.suits_jump`.

## Landing page v3 (Forest)
The whole `landing.*` namespace was rewritten for the new public landing page (web only; Android does not show it). Everything in hi and mr is a machine draft. The old `landing.*` keys were removed (only the web landing page used them); `landing.meta_title` and `landing.meta_description` are unchanged.
- [ ] **hi/mr `landing.hero.title`, `landing.hero.lead`**: the headline and the line under it. Check the headline reads as two short sentences and fits on two or three lines on a phone. The lead keeps "English, हिंदी and मराठी" with each language name in its own script on purpose.
- [ ] **hi/mr `landing.hero.stage.*`, `landing.hero.found.*`, `landing.hero.found_title`, `landing.hero.answer_title`, `landing.hero.answer_note`, `landing.hero.goal.*`**: the scroll story (pick up the pack, turn it over, scan, answer), the "What SmartNutri found" card (maltodextrin, palm oil, salt, each with a short note) and the per-person answer card. `goal.*` are neutral two-word labels for three example people ("Blood sugar", "Blood pressure", "Building muscle"). Check none of them reads as a diagnosis or as a promise to manage a condition.
- [ ] **hi/mr `landing.demo.*`**: the "Try it yourself" demo. `example_note` must say clearly that these are example products and example people, not the reader's results. `person.*` / `person_detail.*` name six example people by their goal or need (no names). `live` and `live_item` are screen-reader announcements ("{product}. {summary}", "{person}: {status}"); check the punctuation reads well aloud (hi uses "।"). `no_reasons` is shown when the rules flagged nothing; check it does not read as "safe".
- [ ] **hi/mr `landing.how.*`**: three steps. `step3_body` lists the four status words through placeholders (`{ok}`, `{caution}`, `{avoid}`, `{unknown}` from `status.*`); check the list joins naturally ("या" / "किंवा").
- [ ] **hi/mr `landing.claims.title`**: "The front says “{claim}”. The label shows {value} g of sugar per 100 g." `{claim}` is `claim.sugar_free`; `{value}` is a number from the example product. Check the units (ग्राम / ग्रॅम) and the quotation marks.
- [ ] **hi/mr `landing.goals.*`**: six goal panels. The titles reuse `user_types.tile.*.title`; the panel text is new. Check every panel is neutral (information, not treatment).
- [ ] **hi/mr `landing.portal.word`**: one large decorative word the page zooms into ("Open." in English). Drafted as "पारदर्शी" / "पारदर्शक" ("transparent"). It is hidden from screen readers; check it is a single short word that reads as a strong statement on its own.
- [ ] **hi/mr `landing.trust.*`**: "Rules decide. AI only explains." (`title_1`, `title_2`, shown as two lines) and three cards: unknown is not safe, information not medical advice, where health data is stored. Both locales now use "अज्ञात" for "Unknown" in `unknown_title`; check it matches how `status.unknown` is used elsewhere, and that `advice_body` does not imply diagnosis or treatment.
- [ ] **hi/mr safety-review rewrites (2026-12)**: these were reworded after the nutrition-safety review so they are literally true; check the translation keeps each condition, not just the gist.
  - `landing.trust.unknown_body`: the "{unknown}, never OK" rule applies when an allergy or diet check needs the ingredients and we can't read them clearly. It must not read as "whenever we can't read the ingredients".
  - `landing.goals.panel.allergy_diet`: "...we say so, and in that case it's never OK". "Never OK" is tied to that case only.
  - `landing.trust.india_title`, `landing.trust.india_body`: health data is *stored* in Mumbai, India; AI models that see health details are *processed* in India; names are removed *before sending*; crash reports and analytics never receive health data. Must not say the data "stays in India".
  - `landing.trust.body`: "nutrition rules we publish (see How we score)". "How we score" should match the wording of `landing.trust.rules_link`.
  - `landing.hero.answer_note`: "Example product and example people". Both must read as examples.
  - mr `landing.demo.person_detail.alert_child`: now "वरून घातलेली साखर" for "added sugar" (was "जास्तीची साखर", which reads as "extra sugar"). Check hi "अतिरिक्त चीनी" is also read as "added", not "too much".
- [ ] **hi/mr `landing.cta.*`, `landing.nav.*`**: the closing call to action and the three nav links ("Try it", "How it works", "Your goal").
- [ ] **hi/mr image alt text (`landing.demo.photo_alt.*`, `landing.how.alt.*`, `landing.claims.alt.*`, `landing.goals.alt.*`, `landing.cta.photo_alt`)**: short descriptions of the photos; check they describe the picture and nothing more.
