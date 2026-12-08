// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get alertAddedSugar => 'अतिरिक्त चीनी';

  @override
  String get alertArtificialSweetener => 'कृत्रिम स्वीटनर';

  @override
  String get alertMaida => 'मैदा';

  @override
  String get alertMsg => 'एमएसजी (मोनोसोडियम ग्लूटामेट)';

  @override
  String get alertPalmOil => 'पाम तेल';

  @override
  String get allergenCrustacean => 'शेलफ़िश (झींगा, केकड़ा आदि)';

  @override
  String get allergenEgg => 'अंडा';

  @override
  String get allergenFish => 'मछली';

  @override
  String get allergenGluten => 'ग्लूटेन';

  @override
  String get allergenMilk => 'दूध';

  @override
  String get allergenMustard => 'सरसों';

  @override
  String get allergenPeanut => 'मूँगफली';

  @override
  String get allergenSesame => 'तिल';

  @override
  String get allergenSoy => 'सोया';

  @override
  String get allergenSulphite => 'सल्फ़ाइट';

  @override
  String get allergenTreeNut => 'ट्री नट्स (बादाम, काजू, अखरोट आदि)';

  @override
  String get alternativesCompare => 'तुलना करें';

  @override
  String alternativesForMember(String name) {
    return '$name के लिए';
  }

  @override
  String get alternativesReasonNoBetterFound =>
      'इस तरह का बेहतर न्यूट्री-स्कोर वाला कोई उत्पाद नहीं मिला।';

  @override
  String get alternativesReasonNoCategory =>
      'इस उत्पाद के लिए अभी हम विकल्प नहीं सुझा सकते।';

  @override
  String get alternativesReasonSourceProteinUnknown =>
      'प्रोटीन की तुलना के लिए इस उत्पाद के लेबल पर प्रोटीन और ऊर्जा की पर्याप्त जानकारी नहीं है।';

  @override
  String get alternativesReasonSourceSupplement =>
      'सप्लीमेंट के लिए हम दूसरे उत्पाद नहीं सुझाते।';

  @override
  String get alternativesReasonSourceUngraded =>
      'तुलना के लिए इस उत्पाद के लेबल पर पर्याप्त जानकारी नहीं है।';

  @override
  String get alternativesSubtitle =>
      'उसी तरह का उत्पाद, बेहतर न्यूट्री-स्कोर के साथ (गणना SmartNutri ने की है)';

  @override
  String alternativesSugars(String value) {
    return 'शर्करा: $value ग्राम प्रति 100 ग्राम/मि.ली.';
  }

  @override
  String get alternativesTitle => 'बेहतर विकल्प';

  @override
  String get appName => 'SmartNutri AI';

  @override
  String get attributionOff => 'डेटा: Open Food Facts (ODbL)';

  @override
  String get attributionSmartnutriRecipe =>
      'SmartNutri की रेसिपी, USDA FoodData Central की सामग्री से। डाइटीशियन की समीक्षा लंबित।';

  @override
  String get attributionUsdaFdc =>
      'पोषण डेटा: USDA FoodData Central (सार्वजनिक डोमेन)';

  @override
  String get authChange => 'बदलें';

  @override
  String get authCodeLabel => '6 अंकों का कोड';

  @override
  String get authEmail => 'ईमेल से जारी रखें';

  @override
  String get authEmailLabel => 'ईमेल पता';

  @override
  String get authError => 'साइन इन नहीं हो सका। कृपया दोबारा कोशिश करें।';

  @override
  String get authGoogle => 'Google से जारी रखें';

  @override
  String get authOr => 'या';

  @override
  String get authPhone => 'फ़ोन से जारी रखें';

  @override
  String get authPhoneLabel => 'फ़ोन नंबर (देश कोड सहित)';

  @override
  String get authSendCode => 'कोड भेजें';

  @override
  String get authSignOut => 'साइन आउट करें';

  @override
  String get authSubtitle =>
      'अपने परिवार के लिए पैकेटबंद खाना जाँचने हेतु साइन इन करें।';

  @override
  String get authTagline =>
      'जानिए कि कोई पैकेज्ड खाना आपके परिवार के हर सदस्य के लिए सही है या नहीं।';

  @override
  String get authTitle => 'साइन इन करें';

  @override
  String get authVerify => 'सत्यापित करें';

  @override
  String get categorySupplement => 'सप्लीमेंट';

  @override
  String get claimDiabeticFriendly => 'डायबिटीज़ के अनुकूल';

  @override
  String get claimHighProtein => 'उच्च प्रोटीन';

  @override
  String get claimLowFat => 'कम वसा';

  @override
  String get claimLowSodium => 'कम सोडियम';

  @override
  String get claimLowSugar => 'कम चीनी';

  @override
  String get claimNoAddedSugar => 'अतिरिक्त चीनी नहीं';

  @override
  String get claimNoRefinedSugar => 'रिफ़ाइंड चीनी नहीं';

  @override
  String get claimProteinAmount => 'प्रोटीन की मात्रा';

  @override
  String claimReasonAddedSugarIngredient(String ingredients) {
    return 'सामग्री में अतिरिक्त चीनी शामिल है: $ingredients।';
  }

  @override
  String get claimReasonBasisUnknown =>
      'दावे में साफ़ नहीं लिखा है कि यह प्रति 100 ग्राम है या प्रति सर्विंग, इसलिए इसे तालिका से जाँचा नहीं जा सकता।';

  @override
  String claimReasonBelowClaimed(String basis, String claimed, String value) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'per_serving': 'प्रति सर्विंग',
      'other': 'प्रति 100 ग्राम',
    });
    return 'पोषण तालिका में $_temp0 $value ग्राम प्रोटीन है, जो दावा किए गए $claimed ग्राम से कम है।';
  }

  @override
  String claimReasonBelowMinimum(String limit, String value) {
    return 'प्रोटीन से $value% ऊर्जा मिलती है, जो इस दावे के लिए ज़रूरी $limit% से कम है।';
  }

  @override
  String claimReasonExceedsLimit(String limit, String value) {
    return 'लेबल पर प्रति 100 ग्राम/मि.ली. $value है, जो इस दावे की सीमा $limit से अधिक है।';
  }

  @override
  String get claimReasonIngredientsUnknown =>
      'सामग्री की सूची उपलब्ध नहीं है, इसलिए इस दावे की जाँच नहीं हो सकती।';

  @override
  String get claimReasonNoStandard =>
      'इस दावे की जाँच के लिए हमारे पास कोई मानक नहीं है।';

  @override
  String claimReasonNutrientMissing(String nutrient) {
    return 'लेबल पर $nutrient की जानकारी नहीं है, इसलिए इस दावे की जाँच नहीं हो सकती।';
  }

  @override
  String get claimReasonOk => 'लेबल की जानकारी इस दावे से मेल खाती है।';

  @override
  String claimReasonOtherProteinSource(String ingredients) {
    return 'सामग्री में प्रोटीन का दूसरा स्रोत भी है: $ingredients।';
  }

  @override
  String claimReasonRefinedSugarIngredient(String ingredients) {
    return 'सामग्री में रिफ़ाइंड चीनी शामिल है: $ingredients।';
  }

  @override
  String get claimReasonWheyNotListed => 'सामग्री की सूची में व्हे नहीं है।';

  @override
  String get claimSourceOfProtein => 'प्रोटीन का स्रोत';

  @override
  String get claimSugarFree => 'चीनी रहित';

  @override
  String get claimVerdictContradicted =>
      'लेबल की जानकारी इस दावे से मेल नहीं खाती';

  @override
  String get claimVerdictSupported =>
      'लेबल की जानकारी इस दावे का समर्थन करती है';

  @override
  String get claimVerdictUnverifiable => 'लेबल से इसकी जाँच नहीं हो सकती';

  @override
  String get claimWheyOnly => '100% व्हे';

  @override
  String get claimWheyProtein => 'व्हे प्रोटीन';

  @override
  String get commonBack => 'वापस';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get commonComingSoon => 'जल्द आ रहा है';

  @override
  String get commonDecreaseAmount => 'मात्रा घटाएँ';

  @override
  String get commonDisclaimer => 'यह जानकारी है, चिकित्सकीय सलाह नहीं।';

  @override
  String get commonErrorTitle => 'कुछ गड़बड़ हो गई';

  @override
  String get commonGoHome => 'होम पेज पर जाएँ';

  @override
  String get commonIncreaseAmount => 'मात्रा बढ़ाएँ';

  @override
  String get commonLoading => 'लोड हो रहा है…';

  @override
  String get commonNotFoundBody =>
      'आप जो पेज ढूँढ रहे हैं, वह मौजूद नहीं है या कहीं और चला गया है।';

  @override
  String get commonOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get commonRetry => 'फिर से कोशिश करें';

  @override
  String get commonSkipToContent => 'सीधे मुख्य सामग्री पर जाएँ';

  @override
  String get compareBetterA => 'यहाँ पहला उत्पाद बेहतर है';

  @override
  String get compareBetterB => 'यहाँ दूसरा उत्पाद बेहतर है';

  @override
  String get compareBetterChip => 'बेहतर';

  @override
  String get compareBetterSame => 'लगभग बराबर';

  @override
  String get compareBetterUnknown =>
      'तुलना नहीं हो सकती: किसी लेबल पर यह मान नहीं है';

  @override
  String get comparePickBoth =>
      'दोनों उत्पाद साथ-साथ देखने के लिए दो उत्पाद चुनें।';

  @override
  String get comparePickSecond => 'तुलना के लिए एक उत्पाद चुनें';

  @override
  String get compareRowEnergyKcal => 'कैलोरी (प्रति 100 ग्राम/मि.ली.)';

  @override
  String get compareRowFiberG => 'फ़ाइबर (प्रति 100 ग्राम/मि.ली.)';

  @override
  String get compareRowGrade => 'न्यूट्री-स्कोर (गणना SmartNutri ने की है)';

  @override
  String get compareRowProteinG => 'प्रोटीन (प्रति 100 ग्राम/मि.ली.)';

  @override
  String get compareRowSaltG => 'नमक (प्रति 100 ग्राम/मि.ली.)';

  @override
  String get compareRowSatFatG => 'संतृप्त वसा (प्रति 100 ग्राम/मि.ली.)';

  @override
  String get compareRowSugarsG => 'शर्करा (प्रति 100 ग्राम/मि.ली.)';

  @override
  String get compareSlotA => 'उत्पाद A';

  @override
  String get compareSlotB => 'उत्पाद B';

  @override
  String get compareSlotChange => 'बदलें';

  @override
  String get compareSlotChoose => 'उत्पाद चुनें';

  @override
  String get compareTitle => 'तुलना करें';

  @override
  String get conditionBuildMuscle => 'मांसपेशियाँ बनाना';

  @override
  String get conditionDiabetes => 'मधुमेह (डायबिटीज़)';

  @override
  String get conditionHypertension => 'उच्च रक्तचाप';

  @override
  String get conditionPcos => 'पीसीओएस';

  @override
  String get conditionPrediabetes => 'प्रीडायबिटीज़';

  @override
  String get conditionWeightLoss => 'वज़न घटाना';

  @override
  String get confirmAddIngredient => 'सामग्री जोड़ें';

  @override
  String get confirmAllergenStatement => 'एलर्जी संबंधी कथन';

  @override
  String get confirmBasis => 'पैक पर मान हैं';

  @override
  String get confirmBasisOptionPer100g => 'प्रति 100 g';

  @override
  String get confirmBasisOptionPerServing => 'प्रति सर्विंग';

  @override
  String get confirmBrand => 'ब्रांड';

  @override
  String get confirmCategory => 'उत्पाद का प्रकार';

  @override
  String get confirmCategoryOptionBeverage => 'पेय';

  @override
  String get confirmCategoryOptionCheese => 'चीज़';

  @override
  String get confirmCategoryOptionFat => 'तेल, वसा, नट्स या बीज';

  @override
  String get confirmCategoryOptionGeneral => 'खाद्य पदार्थ';

  @override
  String get confirmCategoryOptionSupplement =>
      'सप्लीमेंट (प्रोटीन पाउडर, व्हे, हेल्थ सप्लीमेंट)';

  @override
  String get confirmCategoryOptionWater => 'पैक्ड पानी';

  @override
  String get confirmCategorySuggestionSupplement =>
      'सामग्री या प्रोटीन की मात्रा से लगता है कि यह सप्लीमेंट (प्रोटीन पाउडर या व्हे) हो सकता है। अगर ऐसा है, तो प्रकार में सप्लीमेंट चुनें।';

  @override
  String get confirmChooseRequired => 'आगे बढ़ने के लिए एक चुनें';

  @override
  String get confirmClaims => 'पैक पर किए गए दावे';

  @override
  String get confirmClearStatementConfirm =>
      'मैंने पैक देख लिया है: यह कथन उस पर छपा नहीं है';

  @override
  String get confirmConfirmValue => 'पैक से मेल खाता है';

  @override
  String confirmDerivedPerServing(String serving) {
    return '$serving g की सर्विंग से निकाला गया';
  }

  @override
  String get confirmFieldAddedSugarsG => 'अतिरिक्त शर्करा (g)';

  @override
  String get confirmFieldCarbsG => 'कार्बोहाइड्रेट (g)';

  @override
  String get confirmFieldEnergyKcal => 'ऊर्जा (kcal)';

  @override
  String get confirmFieldFatG => 'कुल वसा (g)';

  @override
  String get confirmFieldFiberG => 'फाइबर (g)';

  @override
  String get confirmFieldProteinG => 'प्रोटीन (g)';

  @override
  String get confirmFieldSaltG => 'नमक (g)';

  @override
  String get confirmFieldSatFatG => 'संतृप्त वसा (g)';

  @override
  String get confirmFieldSodiumMg => 'सोडियम (mg)';

  @override
  String get confirmFieldSugarsG => 'कुल शर्करा (g)';

  @override
  String get confirmFieldTransFatG => 'ट्रांस वसा (g)';

  @override
  String get confirmIngredients => 'सामग्री';

  @override
  String get confirmLabelPhoto =>
      'आपके लेबल की फ़ोटो। बड़ा करने के लिए छुएँ और मानों को उससे मिलाएँ।';

  @override
  String get confirmLeaveBlankHint => 'अगर छपा न हो तो खाली छोड़ें';

  @override
  String get confirmMayContainStatement => '\"हो सकता है\" वाला कथन';

  @override
  String get confirmName => 'उत्पाद का नाम';

  @override
  String get confirmNotMedicalAdvice => 'यह जानकारी है, चिकित्सकीय सलाह नहीं।';

  @override
  String get confirmOpenExisting => 'सहेजा गया उत्पाद खोलें';

  @override
  String get confirmRemoveIngredient => 'यह सामग्री हटाएँ';

  @override
  String get confirmSave => 'पुष्टि करें और सहेजें';

  @override
  String get confirmSectionAllergens => 'एलर्जी कारक';

  @override
  String get confirmSectionNutrition => 'पोषण तालिका';

  @override
  String get confirmSectionPack => 'पैक पर दावे और निशान';

  @override
  String get confirmSectionProduct => 'उत्पाद';

  @override
  String get confirmServingSize => 'सर्विंग साइज़ (g)';

  @override
  String get confirmSodium => 'सोडियम';

  @override
  String get confirmSodiumUnit => 'पैक पर सोडियम की इकाई';

  @override
  String get confirmSodiumUnitOptionG => 'g';

  @override
  String get confirmSodiumUnitOptionMg => 'mg';

  @override
  String get confirmSubtitle =>
      'हर मान को पैक से मिलाकर जाँचें। जो छपा न हो उसे खाली छोड़ें।';

  @override
  String get confirmTitle => 'लेबल के मान जाँचें';

  @override
  String get confirmVegMarkNonVeg => 'मांसाहारी (भूरा निशान)';

  @override
  String get confirmVegMarkNone => 'पैक पर कोई निशान नहीं';

  @override
  String get confirmVegMarkTitle => 'शाकाहारी या मांसाहारी निशान';

  @override
  String get confirmVegMarkVeg => 'शाकाहारी (हरा निशान)';

  @override
  String get confirmWithheldHint =>
      'पैक पर यह मान जाँचें, फिर पुष्टि के लिए टिक करें।';

  @override
  String get consentAgree => 'मैं सहमत हूँ';

  @override
  String get consentAiOptional =>
      'वैकल्पिक। इसके बिना भी आपको हर नतीजा मिलेगा, बस AI की व्याख्या नहीं मिलेगी।';

  @override
  String get consentAiProcessingBody =>
      'SmartNutri को हर नतीजे का सारांश, बिना नामों के, भारत में प्रोसेस होने वाली AI सेवा को भेजने दें, ताकि एक छोटी व्याख्या लिखी जा सके। नतीजा कभी AI तय नहीं करता।';

  @override
  String get consentAiProcessingTitle => 'AI से व्याख्या';

  @override
  String get consentDecline => 'अभी नहीं';

  @override
  String get consentGranted => 'सहमति दी गई';

  @override
  String get consentHealthDataBody =>
      'आप जो एलर्जी, स्वास्थ्य स्थितियाँ, लक्ष्य, ऊँचाई और वज़न दर्ज करते हैं, SmartNutri उनसे परिवार के हर सदस्य के लिए उत्पादों की जाँच करता है। यह जानकारी है, चिकित्सा सलाह नहीं। आप यह सहमति कभी भी वापस ले सकते हैं।';

  @override
  String get consentHealthDataTitle => 'स्वास्थ्य डेटा';

  @override
  String get consentNeedsUpdate => 'अपडेट हुआ है, कृपया देखें';

  @override
  String get consentNotGranted => 'सहमति नहीं दी गई';

  @override
  String get consentPromptBody =>
      'जारी रखने के लिए कृपया इनसे सहमति दें। आप अपनी प्रोफ़ाइल से कभी भी सहमति वापस ले सकते हैं।';

  @override
  String get consentPromptTitle => 'आपकी सहमति चाहिए';

  @override
  String get consentRequiredNote =>
      'एलर्जी, स्वास्थ्य स्थितियाँ, लक्ष्य, ऊँचाई या वज़न सहेजने के लिए ज़रूरी है।';

  @override
  String get consentRequiredToContinue =>
      'आगे बढ़ने के लिए कृपया देखें और सहमति दें।';

  @override
  String get consentReviewAgree => 'पढ़ें और सहमति दें';

  @override
  String get consentTermsBody =>
      'मैं SmartNutri की उपयोग की शर्तों और गोपनीयता नीति से सहमत हूँ।';

  @override
  String get consentTermsStepBody =>
      'कृपया हमारी उपयोग की शर्तें और गोपनीयता सूचना पढ़ें। उत्पादों की जाँच और स्कैन करने के लिए आपको इनसे सहमत होना होगा।';

  @override
  String get consentTermsStepLeaveNote =>
      'सहमत नहीं होना चाहते? आप साइन आउट कर सकते हैं, या अपनी प्रोफ़ाइल से अपना खाता हटा सकते हैं।';

  @override
  String get consentTermsStepReadPrivacy => 'गोपनीयता सूचना';

  @override
  String get consentTermsStepReadTerms => 'उपयोग की शर्तें';

  @override
  String get consentTermsStepTitle => 'शुरू करने से पहले';

  @override
  String get consentTermsStepUpdatedBody =>
      'हमारी उपयोग की शर्तें या गोपनीयता सूचना बदल गई है। उत्पादों की जाँच और स्कैन जारी रखने के लिए कृपया इन्हें पढ़ें और फिर से सहमति दें।';

  @override
  String get consentTermsStepUpdatedTitle => 'हमने अपनी शर्तें अपडेट की हैं';

  @override
  String get consentTermsTitle => 'उपयोग की शर्तें';

  @override
  String get consentTermsWithdrawConfirm =>
      'सहमति वापस लेने पर, जब तक आप फिर से सहमति नहीं देते, आप उत्पादों की जाँच या स्कैन नहीं कर पाएँगे। आपका सहेजा गया डेटा तब तक रहेगा जब तक आप अपना खाता नहीं हटाते।';

  @override
  String get consentUpdateNote =>
      'हमने यह जानकारी अपडेट की है। कृपया इसे पढ़ें और फिर से सहमति दें।';

  @override
  String get consentUpdatesBanner =>
      'हमने कुछ सहमति की जानकारी अपडेट की है। कृपया उन्हें देखें।';

  @override
  String get consentWithdraw => 'सहमति वापस लें';

  @override
  String get customFoodBarcode => 'बारकोड (वैकल्पिक)';

  @override
  String get customFoodBasisG => 'ग्राम में मापा गया';

  @override
  String get customFoodBasisMl => 'मि.ली. में मापा गया';

  @override
  String get customFoodBrand => 'ब्रांड (वैकल्पिक)';

  @override
  String get customFoodDelete => 'खाना हटाएँ';

  @override
  String get customFoodDeleteConfirm =>
      'यह खाना हटाएँ? जो भोजन आप पहले दर्ज कर चुके हैं, उनके मान वैसे ही रहेंगे।';

  @override
  String get customFoodDensity => '1 मि.ली. में ग्राम (वैकल्पिक)';

  @override
  String get customFoodDensityHint =>
      'कटोरी, कप या गिलास को ग्राम में बदलने के लिए चाहिए। पता न हो तो खाली छोड़ें।';

  @override
  String get customFoodFieldSalt => 'नमक (ग्राम)';

  @override
  String get customFoodFieldSatFat => 'संतृप्त वसा (ग्राम)';

  @override
  String get customFoodFieldSodium => 'सोडियम (मि.ग्रा.)';

  @override
  String get customFoodFieldSugars => 'शर्करा (ग्राम)';

  @override
  String get customFoodHistoryKept =>
      'जो भोजन आप पहले दर्ज कर चुके हैं, वे जैसे थे वैसे ही रहेंगे।';

  @override
  String get customFoodName => 'नाम';

  @override
  String get customFoodPortions => 'आपके अपने माप';

  @override
  String get customFoodSave => 'खाना सहेजें';

  @override
  String get customFoodSaved => 'खाना सहेज लिया';

  @override
  String get customFoodServingSize => 'सर्विंग का आकार';

  @override
  String get customFoodTitle => 'मेरा खाना';

  @override
  String get diaryAdd => 'खाना जोड़ें';

  @override
  String get diaryAddRecentFavourites => 'हाल के और पसंदीदा';

  @override
  String get diaryAddShort => '+ जोड़ें';

  @override
  String diaryAddToSlot(String slot) {
    return '$slot में जोड़ें';
  }

  @override
  String get diaryConsumed => 'खाया';

  @override
  String diaryCopied(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# आइटम कॉपी हुए',
      one: '# आइटम कॉपी हुआ',
    );
    return '$_temp0';
  }

  @override
  String get diaryCopyDay => 'कोई दिन कॉपी करें';

  @override
  String get diaryCopyMeal => 'यह भोजन कॉपी करें';

  @override
  String get diaryCopyPickDay => 'कोई दिन चुनें';

  @override
  String get diaryCopyPickMeal => 'कोई भोजन चुनें';

  @override
  String get diaryCopyTo => 'यहाँ कॉपी करें…';

  @override
  String get diaryCopyYesterday => 'कल का कॉपी करें';

  @override
  String get diaryDelete => 'हटाएँ';

  @override
  String get diaryDeleteConfirm => 'इस आइटम को अपनी डायरी से हटाएँ?';

  @override
  String get diaryDisclaimer =>
      'यह जानकारी है, चिकित्सा सलाह नहीं। दैनिक गाइड अनुमान हैं और चिकित्सक की समीक्षा के लिए लंबित हैं।';

  @override
  String get diaryEdit => 'बदलें';

  @override
  String get diaryEmptyDay => 'अभी कुछ दर्ज नहीं हुआ।';

  @override
  String get diaryEyeHide => 'संख्याएँ छिपाएँ';

  @override
  String get diaryEyeShow => 'संख्याएँ दिखाएँ';

  @override
  String diaryGramsLine(String grams) {
    return '$grams ग्राम';
  }

  @override
  String get diaryHiddenNumbers =>
      'संख्याएँ छिपी हैं। आप इसे सेटिंग्स में बदल सकते हैं।';

  @override
  String get diaryIncomplete =>
      'कुछ चीज़ों में यह मान नहीं दिखता, इसलिए असली कुल ज़्यादा हो सकता है।';

  @override
  String diaryLeft(String value) {
    return '$value बचा';
  }

  @override
  String get diaryMarkPartial => 'आंशिक रूप से दर्ज किया हुआ चिह्नित करें';

  @override
  String get diaryMealMenu => 'भोजन के विकल्प';

  @override
  String get diaryMove => 'दूसरे भोजन में ले जाएँ';

  @override
  String get diaryNextDay => 'अगला दिन';

  @override
  String get diaryNoGuide => 'अपनी दैनिक गाइड सेट करें, या बस खाना दर्ज करें।';

  @override
  String diaryOfTarget(String eaten, String target) {
    return '$target में से $eaten';
  }

  @override
  String diaryOver(String value) {
    return '$value ज़्यादा';
  }

  @override
  String get diaryPartialBadge => 'आंशिक रूप से दर्ज';

  @override
  String get diaryPartialNote =>
      'आंशिक रूप से दर्ज किए दिन साप्ताहिक औसत में शामिल नहीं होते।';

  @override
  String get diaryPickDate => 'तारीख़ चुनें';

  @override
  String diaryPortionLine(String grams, String quantity, String unit) {
    return '$quantity $unit · $grams ग्राम';
  }

  @override
  String diaryPortionLineMl(String amount, String quantity, String unit) {
    return '$quantity $unit · $amount मिली';
  }

  @override
  String get diaryPrevDay => 'पिछला दिन';

  @override
  String get diaryQuickAddCarbs => 'कार्ब्स (ग्राम)';

  @override
  String get diaryQuickAddEnergy => 'कैलोरी';

  @override
  String get diaryQuickAddFat => 'वसा (ग्राम)';

  @override
  String get diaryQuickAddFibre => 'फ़ाइबर (ग्राम)';

  @override
  String get diaryQuickAddName => 'झटपट जोड़ें';

  @override
  String get diaryQuickAddNameLabel => 'नाम (वैकल्पिक)';

  @override
  String get diaryQuickAddProtein => 'प्रोटीन (ग्राम)';

  @override
  String get diaryQuickAddTitle => 'झटपट जोड़ें';

  @override
  String get diaryQuickBadge => 'आपने खुद दर्ज किया';

  @override
  String get diaryRemaining => 'बचा हुआ';

  @override
  String diaryServingsLine(String grams, num servings) {
    String _temp0 = intl.Intl.pluralLogic(
      servings,
      locale: localeName,
      other: '# सर्विंग',
      one: '# सर्विंग',
    );
    return '$_temp0 · $grams ग्राम';
  }

  @override
  String get diaryShareWeek => 'इस हफ़्ते को शेयर करें';

  @override
  String get diarySlotBreakfast => 'नाश्ता';

  @override
  String get diarySlotDinner => 'रात का खाना';

  @override
  String get diarySlotLunch => 'दोपहर का खाना';

  @override
  String get diarySlotSnack => 'स्नैक्स';

  @override
  String get diarySlotsAdd => 'भोजन जोड़ें';

  @override
  String get diarySlotsDuplicate => 'इस नाम का भोजन आपके पास पहले से है।';

  @override
  String get diarySlotsLastActive => 'कम से कम एक भोजन रखें।';

  @override
  String diarySlotsLimit(String max) {
    return 'आप अधिकतम $max भोजन रख सकते हैं।';
  }

  @override
  String get diarySlotsManage => 'भोजन बदलें';

  @override
  String diarySlotsMoveDown(String title) {
    return '$title को नीचे ले जाएँ';
  }

  @override
  String diarySlotsMoveUp(String title) {
    return '$title को ऊपर ले जाएँ';
  }

  @override
  String get diarySlotsNameHint =>
      'आप जो नाम लिखेंगे, वह ठीक वैसा ही रखा जाएगा।';

  @override
  String get diarySlotsPickAgain =>
      'वह भोजन हटा दिया गया था। कृपया इस आइटम के लिए कोई दूसरा भोजन चुनें।';

  @override
  String get diarySlotsRemove => 'यह भोजन हटाएँ';

  @override
  String get diarySlotsRemoveNote =>
      'यहाँ जो खाना आप पहले लॉग कर चुके हैं, वह आपकी डायरी में रहेगा।';

  @override
  String get diarySlotsRemoved => 'हटाया गया भोजन';

  @override
  String get diarySlotsRemovedBadge => 'हटाया गया भोजन';

  @override
  String get diarySlotsRename => 'नाम बदलें';

  @override
  String get diarySlotsReorder => 'क्रम बदलें';

  @override
  String get diarySlotsResetName => 'मूल नाम इस्तेमाल करें';

  @override
  String get diarySlotsTimeEnd => 'खत्म होने का समय';

  @override
  String get diarySlotsTimeStart => 'शुरू होने का समय';

  @override
  String get diarySlotsTimeWindow => 'आम समय (वैकल्पिक)';

  @override
  String get diarySlotsTimeWindowHint =>
      'खाना जोड़ते समय हम इससे भोजन सुझाते हैं।';

  @override
  String get diaryTargetsConsent =>
      'अपनी दैनिक गाइड देखने के लिए, SmartNutri को अपनी सेहत की जानकारी इस्तेमाल करने की अनुमति दें।';

  @override
  String get diaryTitle => 'डायरी';

  @override
  String get diaryToday => 'आज';

  @override
  String get diaryViewDay => 'दिन';

  @override
  String get diaryViewProgress => 'प्रगति';

  @override
  String get diaryWaitingSync => 'सिंक होने की प्रतीक्षा में';

  @override
  String diaryWeekAtLeast(String value) {
    return 'कम से कम $value';
  }

  @override
  String diaryWeekAverage(num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '# दर्ज किए दिनों का औसत',
      one: '# दर्ज किए दिन का औसत',
    );
    return '$_temp0';
  }

  @override
  String diaryWeekProteinDays(String days, String met) {
    return '$days दर्ज किए दिनों में से $met दिन प्रोटीन गाइड तक पहुँचे';
  }

  @override
  String get diaryWeekTitle => 'इस हफ़्ते';

  @override
  String get dietEggetarian => 'अंडाहारी (अंडा खाने वाला शाकाहारी)';

  @override
  String get dietJain => 'जैन';

  @override
  String get dietNonVeg => 'मांसाहारी';

  @override
  String get dietVeg => 'शाकाहारी';

  @override
  String get dietVegan => 'वीगन';

  @override
  String get errorAdaptiveNotEnabled => 'यह विकल्प अभी उपलब्ध नहीं है।';

  @override
  String get errorAiUnavailable =>
      'आवाज़ वाले जवाब अभी उपलब्ध नहीं हैं। कृपया बाद में फिर कोशिश करें।';

  @override
  String get errorAudioTooLarge =>
      'यह रिकॉर्डिंग बहुत बड़ी है। कृपया छोटा सवाल पूछें।';

  @override
  String get errorAudioTooLong =>
      'यह रिकॉर्डिंग 30 सेकंड से लंबी है। कृपया छोटा सवाल पूछें।';

  @override
  String get errorAudioUnsupported =>
      'हम यह रिकॉर्डिंग चला नहीं पाए। कृपया फिर कोशिश करें।';

  @override
  String get errorAuthInvalid =>
      'आपका सत्र समाप्त हो गया है। कृपया फिर से साइन इन करें।';

  @override
  String get errorAuthRequired => 'कृपया साइन इन करें।';

  @override
  String get errorBarcodeAlreadyUsed =>
      'इस बारकोड वाला खाना आपके पास पहले से है।';

  @override
  String get errorBetaFull =>
      'SmartNutri का मुफ़्त बीटा अभी पूरा भर चुका है। आपकी रुचि के लिए धन्यवाद — कृपया कुछ समय बाद फिर देखें।';

  @override
  String get errorBodyFatOutOfRange =>
      'कृपया 3 से 70 के बीच शरीर में वसा प्रतिशत दर्ज करें।';

  @override
  String get errorConsentRequired =>
      'एलर्जी, स्वास्थ्य स्थितियाँ, लक्ष्य, ऊँचाई या वज़न सहेजने के लिए, कृपया पहले स्वास्थ्य डेटा के उपयोग के लिए सहमति दें।';

  @override
  String get errorConsentVersionMismatch =>
      'सहमति का पाठ अपडेट हो गया है। कृपया पेज फिर से लोड करके उसे दोबारा देखें।';

  @override
  String get errorCopySourceEmpty => 'वहाँ कॉपी करने के लिए कुछ नहीं है।';

  @override
  String get errorCopyTooMany =>
      'एक साथ कॉपी करने के लिए बहुत ज़्यादा आइटम हैं। एक बार में एक भोजन कॉपी करें।';

  @override
  String get errorCustomFoodNotFound => 'हमें आपका वह खाना नहीं मिला।';

  @override
  String get errorCustomFoodNutrientsEmpty =>
      'ऊर्जा डालें, या प्रोटीन, कार्ब्स या फैट में से कम से कम एक डालें।';

  @override
  String get errorDateInFuture => 'वह तारीख़ अभी आई नहीं है।';

  @override
  String get errorDateRangeTooLong => 'कृपया 400 दिन तक की अवधि चुनें।';

  @override
  String get errorDateTooOld => 'आप सिर्फ़ पिछले 30 दिनों में जोड़ सकते हैं।';

  @override
  String get errorDeletionIncomplete =>
      'हम आपका खाता पूरी तरह हटा नहीं सके। कृपया फिर से कोशिश करें; जो हट चुका है वह वापस नहीं आएगा।';

  @override
  String get errorDiaryMemberNotEnabled =>
      'दैनिक गाइड अभी सिर्फ़ आपकी अपनी प्रोफ़ाइल के लिए उपलब्ध हैं।';

  @override
  String get errorEatenAtOutOfRange => 'पिछले 30 दिनों के भीतर का समय चुनें।';

  @override
  String get errorExtractionFailed =>
      'हम यह लेबल नहीं पढ़ पाए। दूसरी फ़ोटो आज़माएँ या जानकारी खुद भरें।';

  @override
  String get errorExtractionUnavailable =>
      'लेबल पढ़ने की सुविधा अभी उपलब्ध नहीं है। बाद में फिर कोशिश करें या जानकारी खुद भरें।';

  @override
  String get errorFatPctOutOfRange =>
      'कृपया कैलोरी में वसा का हिस्सा 20% से 30% के बीच चुनें।';

  @override
  String get errorFavouriteLimit =>
      'आप 200 तक पसंदीदा रख सकते हैं। नया जोड़ने के लिए एक हटाएँ।';

  @override
  String get errorFavouriteNotFound => 'वह पसंदीदा नहीं मिला।';

  @override
  String get errorFollowUpWithoutType =>
      'कृपया अपने जवाब जाँचें और फिर से कोशिश करें।';

  @override
  String get errorFoodNotFound => 'हमें वह खाना नहीं मिला।';

  @override
  String get errorFoodRetired =>
      'यह व्यंजन अब उपलब्ध नहीं है, इसलिए इसे दोबारा नहीं जोड़ा जा सकता। आपकी पहले की प्रविष्टियाँ जैसी हैं वैसी रहेंगी।';

  @override
  String get errorForbidden => 'आपके पास इसकी पहुँच नहीं है।';

  @override
  String get errorGoalNotAllowedMinor =>
      'दैनिक गाइड वयस्कों के लिए हैं। आप फिर भी खाना दर्ज कर सकते हैं।';

  @override
  String get errorGoalNotAllowedUnderweight =>
      'इसके बजाय हम आपको स्थिर वज़न बनाए रखने में मदद कर सकते हैं।';

  @override
  String get errorGoalSettingsNotFound => 'पहले अपनी दैनिक गाइड सेट करें।';

  @override
  String get errorHttpError => 'कुछ गड़बड़ हो गई। कृपया फिर से कोशिश करें।';

  @override
  String get errorImageQualityLow =>
      'यह फ़ोटो साफ़ नहीं पढ़ी जा रही। कृपया फिर से फ़ोटो लें।';

  @override
  String get errorImageTooLarge =>
      'यह फ़ोटो बहुत बड़ी है। कृपया 8 MB से छोटी फ़ोटो इस्तेमाल करें।';

  @override
  String get errorImplausibleValue =>
      'कुछ मान सही नहीं लगते। कृपया चिह्नित फ़ील्ड जाँचें, या उन्हें खाली छोड़ दें।';

  @override
  String get errorInternalError => 'कुछ गड़बड़ हो गई। कृपया फिर से कोशिश करें।';

  @override
  String get errorInvalidBarcode => 'यह सही बारकोड नहीं लगता।';

  @override
  String get errorInvalidProductRef => 'जाँचने के लिए एक उत्पाद चुनें।';

  @override
  String get errorMealNotFound => 'यह खाने की एंट्री नहीं मिली।';

  @override
  String get errorMealSlotArchived =>
      'यह भोजन हटा दिया गया है। कोई दूसरा भोजन चुनें।';

  @override
  String get errorMealSlotLabelDuplicate =>
      'इस नाम का भोजन आपके पास पहले से है।';

  @override
  String get errorMealSlotLastActive => 'कम से कम एक भोजन रखना ज़रूरी है।';

  @override
  String get errorMealSlotLimitReached =>
      'अधिकतम 6 सक्रिय भोजन रखे जा सकते हैं। पहले एक हटाएँ।';

  @override
  String get errorMealSlotNotFound => 'यह भोजन नहीं मिला।';

  @override
  String get errorMemberLimit => 'आप परिवार के अधिकतम 10 सदस्य जोड़ सकते हैं।';

  @override
  String get errorMemberNotFound => 'परिवार का यह सदस्य नहीं मिला।';

  @override
  String get errorMethodNotAllowed =>
      'यह कार्य समर्थित नहीं है। कृपया ऐप अपडेट करें।';

  @override
  String get errorNetwork => 'इंटरनेट कनेक्शन नहीं है।';

  @override
  String get errorNotFound => 'नहीं मिला।';

  @override
  String get errorOffUnavailable =>
      'उत्पाद डेटाबेस अभी व्यस्त है। कृपया थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get errorPayloadTooLarge =>
      'यह अनुरोध बहुत बड़ा है। कृपया कम डेटा के साथ फिर से कोशिश करें।';

  @override
  String get errorPhoneOtpDisabled =>
      'फ़ोन से साइन-इन अभी उपलब्ध नहीं है। कृपया ईमेल या Google से साइन इन करें।';

  @override
  String get errorPortionRequired => 'कितना खाया, चुनें: सर्विंग या ग्राम।';

  @override
  String get errorPrimaryMember => 'आपकी अपनी प्रोफ़ाइल हटाई नहीं जा सकती।';

  @override
  String get errorProductExists => 'यह उत्पाद पहले से सहेजा गया है।';

  @override
  String get errorProductNotFound => 'यह उत्पाद अभी हमें नहीं मिला।';

  @override
  String get errorQuantityOutOfRange =>
      'यह मात्रा बहुत ज़्यादा या बहुत कम है। संख्या जाँचकर फिर कोशिश करें।';

  @override
  String get errorQuickAddEnergyRequired => 'इसे जोड़ने के लिए कैलोरी भरें।';

  @override
  String get errorRateLimited => 'बहुत अधिक अनुरोध। कृपया थोड़ी देर रुकें।';

  @override
  String get errorRateLimitedScans =>
      'आप आज की लेबल-स्कैन सीमा तक पहुँच गए हैं।';

  @override
  String get errorRateLimitedVoice =>
      'आप आज की आवाज़ से प्रश्न पूछने की सीमा तक पहुँच गए हैं।';

  @override
  String get errorRateNotAllowed =>
      'वह गति उपलब्ध नहीं है। कृपया दिखाए गए विकल्पों में से चुनें।';

  @override
  String get errorRecipeIngredientLimit =>
      'एक रेसिपी में 1 से 50 सामग्री हो सकती हैं।';

  @override
  String get errorRecipeNotFound => 'हमें वह रेसिपी नहीं मिली।';

  @override
  String get errorRecipeWeightInvalid =>
      'रेसिपी का वज़न ठीक नहीं लग रहा। पकने के बाद का वज़न जाँचें।';

  @override
  String get errorScanImageNotFound =>
      'वह फ़ोटो हमें नहीं मिली। कृपया फ़ोटो फिर से लें या अपलोड करें।';

  @override
  String get errorScanNotFound =>
      'यह लेबल स्कैन नहीं मिला। कृपया लेबल फिर से स्कैन करें।';

  @override
  String get errorSearchQueryTooShort => 'खोजने के लिए कम से कम 3 अक्षर लिखें।';

  @override
  String get errorServingSizeUnknown =>
      'इस पैक पर सर्विंग का आकार नहीं लिखा है। मात्रा ग्राम में भरें।';

  @override
  String get errorStorageUnavailable =>
      'हम अभी फ़ोटो संभाल नहीं पाए। कृपया थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get errorTargetWeightTooLow => 'कृपया ज़्यादा लक्ष्य वज़न चुनें।';

  @override
  String get errorTimezoneInvalid => 'यह समय क्षेत्र पहचाना नहीं गया।';

  @override
  String get errorUnauthorized => 'कृपया साइन इन करें।';

  @override
  String get errorUnitGramsUnknown =>
      'इस माप के ग्राम हमें अभी पता नहीं हैं। ग्राम में मात्रा डालें या अपना मान सेट करें।';

  @override
  String get errorUnitNotSupported =>
      'यह माप यहाँ उपलब्ध नहीं है। कोई दूसरा चुनें।';

  @override
  String get errorUnsupportedImage =>
      'कृपया JPEG, PNG या WebP फ़ोटो इस्तेमाल करें।';

  @override
  String get errorUserTypeNotSelected =>
      'अपने लिए चुने गए विकल्पों में से एक चुनें।';

  @override
  String get errorUserTypesNotFound =>
      'पहले बताइए कि आप SmartNutri क्यों इस्तेमाल कर रहे हैं।';

  @override
  String get errorValidationError => 'कृपया चिह्नित फ़ील्ड जाँचें।';

  @override
  String get errorVoiceNotUnderstood =>
      'हमें कोई सवाल सुनाई नहीं दिया। कृपया बटन दबाए रखें और साफ़ बोलें।';

  @override
  String get errorWeightNeedsConfirm =>
      'यह वज़न आपके पिछले वज़न से काफ़ी अलग है। कृपया पुष्टि करें।';

  @override
  String get errorWeightNotFound => 'वह वज़न नहीं मिला।';

  @override
  String get errorWeightOutOfRange => '2 से 300 किग्रा के बीच वज़न लिखें।';

  @override
  String get explanationAiNote =>
      'ऊपर के नतीजों से AI ने लिखा है। यह कभी कोई नतीजा नहीं बदलता।';

  @override
  String get explanationFallbackTip1 =>
      'मिलते-जुलते उत्पादों के लेबल की तुलना करें और कम चीनी व कम नमक वाला चुनें।';

  @override
  String get explanationFallbackTip2 =>
      'पैक पर सर्विंग का आकार देखें: लेबल के मान प्रति 100 ग्राम या 100 मि.ली. होते हैं।';

  @override
  String get explanationFallbackTip3 =>
      'अगर आपको कोई स्वास्थ्य समस्या है, तो बदलाव से पहले अपने डॉक्टर या डाइटीशियन से पूछें।';

  @override
  String get explanationSourceFallbackNote =>
      'AI से समझाने की सुविधा अभी उपलब्ध नहीं है, इसलिए यह सारांश हमारे नियमों से बना है।';

  @override
  String get explanationTipsTitle => 'सुझाव';

  @override
  String get explanationTitle => 'यह नतीजा क्यों';

  @override
  String get familyBody =>
      'परिवार के हर सदस्य को उनकी उम्र, एलर्जी और खान-पान के साथ जोड़ें, ताकि हर नतीजा उनके हिसाब से हो।';

  @override
  String get familyComingSoonBody =>
      'हर सदस्य की उम्र, एलर्जी और आहार जोड़ें, ताकि हर किसी के लिए अलग नतीजा मिले।';

  @override
  String get familyComingSoonTitle => 'परिवार प्रोफ़ाइल जल्द आ रही हैं';

  @override
  String get familyTitle => 'परिवार';

  @override
  String get favouritesAdd => 'पसंदीदा में जोड़ें';

  @override
  String get favouritesAdded => 'पसंदीदा में जोड़ा गया';

  @override
  String get favouritesEmpty => 'अभी कोई पसंदीदा नहीं';

  @override
  String get favouritesLimit => 'आप 200 तक पसंदीदा रख सकते हैं।';

  @override
  String get favouritesLogAgain => 'फिर से दर्ज करें';

  @override
  String favouritesMealItems(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# आइटम',
      one: '# आइटम',
    );
    return '$_temp0';
  }

  @override
  String get favouritesMealName => 'भोजन का नाम';

  @override
  String get favouritesMealNameHint =>
      'आप जो नाम लिखते हैं, वह ठीक वैसा ही रखा जाता है।';

  @override
  String get favouritesRemove => 'पसंदीदा से हटाएँ';

  @override
  String get favouritesSaveMeal => 'पसंदीदा भोजन के रूप में सहेजें';

  @override
  String get foodsBlankIsUnknown =>
      'पता न हो तो खाली छोड़ें। खाली को कभी 0 नहीं गिना जाता।';

  @override
  String get foodsDishIngredients => 'इनसे बना';

  @override
  String get foodsFavourites => 'पसंदीदा';

  @override
  String get foodsGroupIndian => 'भारतीय खाना';

  @override
  String get foodsGroupMine => 'मेरे खाने और रेसिपी';

  @override
  String get foodsGroupPackaged => 'पैकेज्ड उत्पाद';

  @override
  String get foodsKindCustomFood => 'मेरा खाना';

  @override
  String get foodsKindDish => 'व्यंजन';

  @override
  String get foodsKindFood => 'खाना';

  @override
  String get foodsKindProduct => 'उत्पाद';

  @override
  String get foodsKindRecipe => 'रेसिपी';

  @override
  String get foodsLoadMore => 'और दिखाएँ';

  @override
  String get foodsMyFoods => 'मेरे खाने और रेसिपी';

  @override
  String get foodsNewFood => 'नया खाना';

  @override
  String get foodsNewRecipe => 'नई रेसिपी';

  @override
  String get foodsNoResults =>
      'कोई खाना नहीं मिला। दूसरा शब्द आज़माएँ या झटपट जोड़ें।';

  @override
  String get foodsNotKnown => 'पता नहीं';

  @override
  String get foodsPartialResults =>
      'कुछ नतीजे लोड नहीं हो सके। फिर कोशिश करें।';

  @override
  String get foodsPortionQuantity => 'मात्रा';

  @override
  String get foodsPortionSave => 'जोड़ें';

  @override
  String get foodsPortionTitle => 'कितना?';

  @override
  String get foodsPreviewNote =>
      'अनुमान। सेव किए गए मान SmartNutri से आते हैं।';

  @override
  String get foodsQuickAdd => 'झटपट जोड़ें';

  @override
  String get foodsRecent => 'हाल के';

  @override
  String get foodsReviewPending =>
      'घरेलू माप और भारतीय व्यंजन अभी डाइटीशियन की समीक्षा के लिए लंबित हैं।';

  @override
  String get foodsSearchPlaceholder => 'खाना, व्यंजन या ब्रांड खोजें';

  @override
  String get foodsValuesPer100g => 'प्रति 100 ग्राम के मान';

  @override
  String get foodsValuesPer100ml => 'प्रति 100 मि.ली. के मान';

  @override
  String get foodsValuesPerServing => 'प्रति सर्विंग के मान';

  @override
  String get footerLinksLabel => 'SmartNutri के बारे में';

  @override
  String get footerTagline =>
      'भारतीय परिवारों के लिए पैकेटबंद खाने की जानकारी।';

  @override
  String get goalBuildMuscle => 'मांसपेशियाँ बनाना';

  @override
  String get goalHealthyEating => 'बेहतर खाना';

  @override
  String get goalWeightGain => 'वज़न बढ़ाना';

  @override
  String get goalWeightLoss => 'वज़न घटाना';

  @override
  String get goodbyeAction => 'साइन इन पर वापस जाएँ';

  @override
  String get goodbyeBody =>
      'आपका खाता और उसका डेटा हटा दिया गया है, और आप साइन आउट हो गए हैं। SmartNutri आज़माने के लिए धन्यवाद।';

  @override
  String get goodbyeMetaTitle => 'खाता हटाया गया';

  @override
  String get goodbyeTitle => 'आपका खाता हटा दिया गया है';

  @override
  String get highInFat => 'वसा अधिक';

  @override
  String highInPercentOfLimit(String pct) {
    return 'सीमा का $pct%';
  }

  @override
  String get highInSalt => 'नमक अधिक';

  @override
  String get highInSatFat => 'संतृप्त वसा अधिक';

  @override
  String get highInSugar => 'चीनी अधिक';

  @override
  String get historyBody =>
      'आप जो उत्पाद जाँचेंगे, वे यहाँ दिखेंगे, ताकि आप उन्हें फिर से ढूँढ सकें।';

  @override
  String get historyComingSoonBody =>
      'आपने जो भी उत्पाद जाँचे हैं, वे सब यहाँ दिखेंगे।';

  @override
  String get historyComingSoonTitle => 'आपका इतिहास जल्द आ रहा है';

  @override
  String get historyEmpty => 'अभी तक कुछ दर्ज नहीं किया गया।';

  @override
  String historyItemAmount(String grams) {
    return '$grams ग्राम';
  }

  @override
  String get historyLoggedTitle => 'क्या खाया गया';

  @override
  String get historyMember => 'परिवार का सदस्य';

  @override
  String get historyNextDay => 'अगला दिन';

  @override
  String get historyPreviousDay => 'पिछला दिन';

  @override
  String get historyRemove => 'हटाएँ';

  @override
  String get historyRemoveConfirm => 'इसे लॉग से हटाएँ?';

  @override
  String get historyThisWeek => 'इस हफ़्ते';

  @override
  String get historyTitle => 'इतिहास';

  @override
  String get historyToday => 'आज';

  @override
  String get homeAddMemberShort => 'जोड़ें';

  @override
  String get homeCardsAllergyCheckAddCta => 'एलर्जी जोड़ें';

  @override
  String homeCardsAllergyCheckMemberLine(String allergens, String name) {
    return '$name: $allergens';
  }

  @override
  String get homeCardsAllergyCheckNone => 'अभी तक कोई एलर्जी नहीं जोड़ी गई।';

  @override
  String get homeCardsAllergyCheckTitle => 'एलर्जी जाँच';

  @override
  String get homeCardsAllergyCheckUnknownNote =>
      'अज्ञात का मतलब है कि हम जाँच नहीं कर पाए, इसलिए उसे कभी सुरक्षित नहीं बताया जाता।';

  @override
  String get homeCardsClaimsTipBody =>
      'शुगर-फ़्री? हम दावों को लेबल से मिलाकर जाँचते हैं।';

  @override
  String get homeCardsClaimsTipTitle => 'पैक पर दावे';

  @override
  String get homeCardsCustomAlertsSetupBody =>
      'ऐसी सामग्री चुनें जिसे हम लेबल पर बताएँ।';

  @override
  String get homeCardsCustomAlertsSetupCta => 'अलर्ट सेट करें';

  @override
  String get homeCardsCustomAlertsSetupTitle => 'सामग्री अलर्ट';

  @override
  String get homeCardsFamilyStripAdd => 'सदस्य जोड़ें';

  @override
  String get homeCardsFamilyStripTitle => 'आपका परिवार';

  @override
  String get homeCardsNotCoveredBody =>
      'अभी शामिल नहीं: थायरॉइड, कोलेस्ट्रॉल, किडनी रोग, गर्भावस्था।';

  @override
  String get homeCardsNotCoveredTitle => 'अभी शामिल नहीं';

  @override
  String get homeCardsProteinClaimsTipBody =>
      'हम प्रोटीन के दावों को पोषण तालिका से मिलाकर जाँचते हैं।';

  @override
  String get homeCardsProteinClaimsTipTitle => 'प्रोटीन के दावे';

  @override
  String get homeCardsProteinSwapsCta => 'ज़्यादा प्रोटीन वाले विकल्प खोजें';

  @override
  String get homeCardsProteinSwapsTitle => 'ज़्यादा प्रोटीन वाले विकल्प';

  @override
  String get homeCardsRecentScansTitle => 'हाल के स्कैन';

  @override
  String get homeCardsTodayProteinTitle => 'आज: प्रोटीन';

  @override
  String get homeCardsTodaySugarSaltTitle => 'आज: चीनी और नमक';

  @override
  String get homeCardsTodayTargetsTitle => 'आज';

  @override
  String get homeCardsUnknownExplainerBody =>
      'जब लेबल पर सामग्री न हो या पढ़ना मुश्किल हो, तो हम जाँच नहीं कर सकते। हम उसे कभी सुरक्षित नहीं दिखाते।';

  @override
  String get homeCardsUnknownExplainerTitle =>
      '\"अज्ञात\" सुरक्षित क्यों नहीं है';

  @override
  String homeCardsWeeklyFamilyBody(String count) {
    return 'पिछले 7 दिनों में आपके परिवार के लिए $count चीज़ें दर्ज हुईं';
  }

  @override
  String get homeCardsWeeklyFamilyTitle => 'इस सप्ताह';

  @override
  String get homeCheckingFor => 'किसके लिए जाँच';

  @override
  String homeFocus(String mode) {
    return 'फ़ोकस: $mode';
  }

  @override
  String get homeFocusChange => 'बदलें';

  @override
  String get homeFocusChangeLabel => 'अपना फ़ोकस बदलें';

  @override
  String get homeHeroBody => 'एक ही बार में पूरे परिवार के लिए पैक जाँचें।';

  @override
  String get homeHeroTitle => 'क्या यह खाना हमारे लिए सही है?';

  @override
  String get homeLabelBody =>
      'बारकोड नहीं है, या उत्पाद हमें अभी पता नहीं? लेबल की फ़ोटो लें।';

  @override
  String get homeLabelPhoto => 'लेबल की फ़ोटो';

  @override
  String get homeLabelTitle => 'लेबल की फ़ोटो लें';

  @override
  String get homeManualBody => 'पैक पर लिखी पोषण जानकारी खुद टाइप करें।';

  @override
  String get homeQuickAddMember => 'परिवार का सदस्य जोड़ें';

  @override
  String get homeQuickCompare => 'तुलना करें';

  @override
  String get homeQuickLogFood => 'खाना दर्ज करें';

  @override
  String get homeQuickLogWeight => 'वज़न दर्ज करें';

  @override
  String get homeQuickTitle => 'झटपट काम';

  @override
  String get homeRecentEmptyBody => 'आप जो उत्पाद जाँचेंगे, वे यहाँ दिखेंगे।';

  @override
  String get homeRecentEmptyTitle => 'अभी कोई स्कैन नहीं';

  @override
  String get homeRecentTitle => 'हाल के स्कैन';

  @override
  String get homeScanBarcode => 'बारकोड स्कैन करें';

  @override
  String get homeScanBody =>
      'कैमरे का इस्तेमाल करें, या बारकोड के नीचे लिखा नंबर टाइप करें।';

  @override
  String get homeScanCta => 'उत्पाद स्कैन करें';

  @override
  String get homeSubtitle => 'आज आप क्या जाँचना चाहेंगे?';

  @override
  String get homeTipsTitle => 'जानने लायक बातें';

  @override
  String homeWelcome(String name) {
    return 'नमस्ते, $name';
  }

  @override
  String get homeWelcomeNoName => 'नमस्ते';

  @override
  String get imageQualityBlur =>
      'फ़ोटो धुंधली है। फ़ोन को स्थिर रखें और फ़ोकस के लिए लेबल पर टैप करें।';

  @override
  String get imageQualityGlare =>
      'रोशनी से फ़ोटो धुल गई है। फ़्लैश बंद करें या पैक को रोशनी से थोड़ा हटाकर झुकाएँ।';

  @override
  String get imageQualityHintGeneric =>
      'अच्छी रोशनी में पूरा लेबल फ़्रेम में रखकर फ़ोटो लें।';

  @override
  String get imageQualityTitle => 'कृपया फ़ोटो दोबारा लें';

  @override
  String get imageQualityTooSmall =>
      'फ़ोटो बहुत छोटी है। पास से फ़ोटो लें, ताकि लेबल पूरी फ़्रेम में आए।';

  @override
  String get labelCameraPermissionDenied =>
      'कैमरा की अनुमति बंद है। लेबल की फ़ोटो लेने के लिए सेटिंग्स में इसे चालू करें, या कोई फ़ोटो चुनें या जानकारी खुद भरें।';

  @override
  String get labelChooseFile => 'फ़ाइल चुनें';

  @override
  String get labelDropHere => 'फ़ोटो यहाँ छोड़ें';

  @override
  String get labelEnterManually => 'जानकारी खुद भरें';

  @override
  String get labelReading => 'लेबल पढ़ा जा रहा है…';

  @override
  String get labelRetake => 'दोबारा लें';

  @override
  String get labelTakePhoto => 'फ़ोटो लें';

  @override
  String get labelTitle => 'लेबल की फ़ोटो लें';

  @override
  String get labelUploading => 'फ़ोटो अपलोड हो रही है…';

  @override
  String get landingClaimsAltOats =>
      'सादे सीरियल पैकेट के पास ओट्स और बादाम का कटोरा';

  @override
  String get landingClaimsAltSfBiscuit =>
      'सादे कागज़ के पैकेट के पास गोल बिस्किट का ढेर';

  @override
  String get landingClaimsAltWheyPowder =>
      'स्पोर्ट्स कपड़ों में एक महिला अपनी रसोई में सादा पाउच पकड़े हुए';

  @override
  String get landingClaimsBody =>
      'हम पैकेट के सामने लिखे दावों को पोषण तालिका और FSSAI की सीमाओं से जाँचते हैं। हमारे तीन उदाहरण उत्पाद:';

  @override
  String get landingClaimsOnFront => 'सामने लिखा है';

  @override
  String landingClaimsTitle(String claim, String value) {
    return 'सामने लिखा है “$claim”। लेबल पर प्रति 100 ग्राम $value ग्राम चीनी है।';
  }

  @override
  String get landingCtaBody =>
      'Android और वेब पर, English, हिंदी और मराठी में।';

  @override
  String get landingCtaPhotoAlt =>
      'शाम को घर की रसोई में कोई अपने फ़ोन पर पैकेट जाँच रहा है';

  @override
  String get landingCtaTitle => 'अगला स्नैक खरीदने से पहले उसे जाँच लें।';

  @override
  String get landingDemoBody =>
      'कोई उत्पाद चुनें, फिर किसी व्यक्ति पर टैप करके देखें कि उसे यह जवाब क्यों मिला।';

  @override
  String get landingDemoExampleNote =>
      'उदाहरण उत्पाद और उदाहरण लोग, SmartNutri के नियमों से जाँचे गए। ये आपके नतीजे नहीं हैं।';

  @override
  String get landingDemoHideWhy => 'वापस';

  @override
  String get landingDemoHint => 'स्वाइप करें या ऐरो की दबाएँ';

  @override
  String landingDemoLive(String product, String summary) {
    return '$product। $summary';
  }

  @override
  String landingDemoLiveItem(String person, String status) {
    return '$person: $status';
  }

  @override
  String get landingDemoNext => 'अगला उत्पाद';

  @override
  String get landingDemoNoReasons =>
      'इस व्यक्ति के लिए किसी नियम ने कुछ भी चिह्नित नहीं किया।';

  @override
  String landingDemoOnFront(String claim) {
    return 'सामने लिखा है: $claim';
  }

  @override
  String get landingDemoPersonAlertChild => 'बच्चा, 9';

  @override
  String get landingDemoPersonBpParent => 'ब्लड प्रेशर';

  @override
  String get landingDemoPersonDetailAlertChild =>
      '9 साल का बच्चा, अतिरिक्त चीनी और कृत्रिम मिठास से परहेज़';

  @override
  String get landingDemoPersonDetailBpParent =>
      '70 साल के माता-पिता, हाई ब्लड प्रेशर के साथ';

  @override
  String get landingDemoPersonDetailDiabeticAdult =>
      '52 साल के वयस्क, डायबिटीज़ के साथ';

  @override
  String get landingDemoPersonDetailPeanutAllergic =>
      'मूँगफली से एलर्जी वाले वयस्क';

  @override
  String get landingDemoPersonDetailVeganAdult => 'वीगन खाना खाने वाले वयस्क';

  @override
  String get landingDemoPersonDetailWeightLossAdult => 'वज़न घटा रहे वयस्क';

  @override
  String get landingDemoPersonDiabeticAdult => 'ब्लड शुगर';

  @override
  String get landingDemoPersonPeanutAllergic => 'मूँगफली से एलर्जी';

  @override
  String get landingDemoPersonVeganAdult => 'वीगन';

  @override
  String get landingDemoPersonWeightLossAdult => 'वज़न घटाना';

  @override
  String get landingDemoPhotoAltCola => 'बर्फ़ के साथ कोला का गिलास';

  @override
  String get landingDemoPhotoAltCurd =>
      'चम्मच के साथ मिट्टी के कटोरे में ताज़ा दही';

  @override
  String get landingDemoPhotoAltNamkeen =>
      'मूँगफली और करी पत्ते वाले नमकीन मिक्सचर का कटोरा';

  @override
  String get landingDemoPhotoAltSfBiscuit =>
      'चाय के कप के पास प्लेट में गोल बिस्किट';

  @override
  String landingDemoPosition(String current, String total) {
    return '$total में से $current';
  }

  @override
  String get landingDemoPrev => 'पिछला उत्पाद';

  @override
  String get landingDemoProductCola => 'कोला';

  @override
  String get landingDemoProductCurd => 'दही';

  @override
  String get landingDemoProductNamkeen => 'नमकीन';

  @override
  String get landingDemoProductSfBiscuit => 'शुगर-फ़्री बिस्किट';

  @override
  String get landingDemoShowWhy => 'क्यों?';

  @override
  String get landingDemoTitle => 'खुद आज़माएँ';

  @override
  String get landingGoalsAltAllergyDiet =>
      'दुकान की शेल्फ़ के सामने पैकेट पकड़े हुए हाथ';

  @override
  String get landingGoalsAltEatBetter => 'दुकान की शेल्फ़ पर स्नैक्स के पैकेट';

  @override
  String get landingGoalsAltFamily => 'फल, सब्ज़ियों, दूध और राशन से भरी टोकरी';

  @override
  String get landingGoalsAltGym =>
      'जिम की बेंच पर प्रोटीन पाउडर का डिब्बा और शेकर';

  @override
  String get landingGoalsAltHealthCondition =>
      'एक बुज़ुर्ग महिला अपनी रसोई में पैकेट का लेबल पढ़ रही हैं';

  @override
  String get landingGoalsAltWeightLoss => 'रोटी, दाल, दही और सलाद वाली थाली';

  @override
  String get landingGoalsBody =>
      'साइन अप करते समय अधिकतम तीन चुनें। हर जवाब के पीछे के नियम सबके लिए एक जैसे हैं।';

  @override
  String get landingGoalsPanelAllergyDiet =>
      'एलर्जन चिह्नित करता है और शाकाहारी, वीगन और जैन जाँचता है। अगर हम सामग्री नहीं पढ़ पाते, तो साफ़ बताते हैं, और उस स्थिति में कभी ठीक नहीं कहते।';

  @override
  String get landingGoalsPanelEatBetter =>
      'उत्पादों की तुलना करें और लेबल की हर पंक्ति समझें।';

  @override
  String get landingGoalsPanelFamily =>
      'बच्चों, माता-पिता या दादा-दादी को जोड़ें। एक ही उत्पाद के लिए हर व्यक्ति को अपना जवाब मिलता है।';

  @override
  String get landingGoalsPanelGym =>
      'प्रति सर्विंग, प्रति 100 ग्राम और प्रति 100 kcal प्रोटीन, और प्रोटीन के दावे लेबल से जाँचे हुए।';

  @override
  String get landingGoalsPanelHealthCondition =>
      'डायबिटीज़, प्री-डायबिटीज़, PCOS या हाई ब्लड प्रेशर के हिसाब से चीनी, नमक और फ़ैट जाँचता है।';

  @override
  String get landingGoalsPanelWeightLoss =>
      'कैलोरी, चीनी और प्रोटीन देखें, और कटोरी और रोटी में खाने की डायरी रखें।';

  @override
  String get landingGoalsTitle => 'आपके लक्ष्य के लिए बना, लक्ष्य जो भी हो।';

  @override
  String get landingHeroAnswerNote =>
      'उदाहरण उत्पाद और उदाहरण लोग, ऐप वाले नियमों से ही जाँचे गए।';

  @override
  String get landingHeroAnswerTitle => 'एक पैकेट। तीन जवाब।';

  @override
  String get landingHeroCanvasLabel =>
      'Sugar Free लिखा बिस्किट का पैकेट पलटकर अपना लेबल दिखाता है, और SmartNutri उसमें माल्टोडेक्सट्रिन, पाम ऑयल और नमक को चिह्नित करता है।';

  @override
  String get landingHeroCtaDemo => 'एक उदाहरण आज़माएँ';

  @override
  String get landingHeroCtaStart => 'शुरू करें';

  @override
  String get landingHeroFoundMaltodextrin => 'माल्टोडेक्सट्रिन';

  @override
  String get landingHeroFoundMaltodextrinNote => 'दूसरे नाम से लिखी चीनी';

  @override
  String get landingHeroFoundPalm => 'पाम ऑयल';

  @override
  String landingHeroFoundPalmNote(String value) {
    return 'सैचुरेटेड फ़ैट ज़्यादा: प्रति 100 ग्राम $value ग्राम';
  }

  @override
  String get landingHeroFoundSalt => 'नमक';

  @override
  String landingHeroFoundSaltNote(String value) {
    return 'प्रति 100 ग्राम $value ग्राम';
  }

  @override
  String get landingHeroFoundTitle => 'SmartNutri को लेबल पर क्या मिला';

  @override
  String get landingHeroGoalBpParent => 'ब्लड प्रेशर';

  @override
  String get landingHeroGoalBuildMuscleAdult => 'मांसपेशियाँ बनाना';

  @override
  String get landingHeroGoalDiabeticAdult => 'ब्लड शुगर';

  @override
  String get landingHeroLabelTitle => 'पैकेट का पिछला हिस्सा';

  @override
  String get landingHeroLead =>
      'SmartNutri लेबल पढ़ता है और उसे आपकी सेहत, डाइट और एलर्जी से मिलाकर देखता है, उनके लिए भी जिनके लिए आप खाना खरीदते हैं। English, हिंदी और मराठी में।';

  @override
  String get landingHeroScrollHint => 'स्क्रॉल करें';

  @override
  String get landingHeroStageAnswer => 'अपना जवाब पाएँ';

  @override
  String get landingHeroStagePick => 'पैकेट उठाएँ';

  @override
  String get landingHeroStageScan => 'लेबल स्कैन करें';

  @override
  String get landingHeroStageTurn => 'उसे पलटें';

  @override
  String get landingHeroStagesLabel => 'स्क्रॉल करने पर क्या होता है';

  @override
  String get landingHeroTitle =>
      'कोई भी पैकेटबंद खाना स्कैन करें। जानें कि यह आपके लिए सही है या नहीं।';

  @override
  String get landingHowAltAnswer =>
      'दुकान के गलियारे में एक आदमी पैकेट पढ़ रहा है';

  @override
  String get landingHowAltCheck =>
      'मेज़ पर बैठी एक महिला फ़ोन पर लेबल की जानकारी जाँच रही है';

  @override
  String get landingHowAltScan =>
      'दुकान की शेल्फ़ पर एक पैकेट के पास फ़ोन पकड़ा हुआ हाथ';

  @override
  String get landingHowStep1Body =>
      'दुकान में या घर पर, फ़ोन को पैकेट की ओर करें। अगर हम उत्पाद को अभी नहीं जानते, तो लेबल की एक फ़ोटो काफ़ी है।';

  @override
  String get landingHowStep1Title => 'बारकोड स्कैन करें, या लेबल की फ़ोटो लें';

  @override
  String get landingHowStep2Body =>
      'हमने लेबल से जो आँकड़े पढ़े, वे आप देखते हैं और उनकी पुष्टि करते हैं। आपकी पुष्टि के बिना कुछ भी सहेजा नहीं जाता।';

  @override
  String get landingHowStep2Title => 'हमने जो पढ़ा, उसे जाँचें';

  @override
  String landingHowStep3Body(
    String avoid,
    String caution,
    String ok,
    String unknown,
  ) {
    return '$ok, $caution, $avoid या $unknown, आपके और आपके जोड़े हर व्यक्ति के लिए, सरल शब्दों में कारणों के साथ।';
  }

  @override
  String get landingHowStep3Title => 'हर व्यक्ति के लिए जवाब पाएँ';

  @override
  String landingHowStepLabel(String n) {
    return 'चरण $n';
  }

  @override
  String get landingHowTitle => 'यह कैसे काम करता है';

  @override
  String get landingKitchenBackdropAlt =>
      'सुबह की रोशनी में रसोई का लकड़ी का काउंटर';

  @override
  String get landingKitchenBody =>
      'मसालों के पाउच, आटा, शाम की चाय के साथ के स्नैक्स। SmartNutri भारतीय रसोई के रोज़मर्रा के पैक पढ़ता है।';

  @override
  String get landingKitchenCredit =>
      'NessBid के पैक Shree Babaji Foods की अनुमति से दिखाए गए हैं। पैक का डिज़ाइन वैसा ही है जैसा ब्रांड ने प्रकाशित किया है; SmartNutri ने इनका विश्लेषण नहीं किया है।';

  @override
  String get landingKitchenListLabel => 'रसोई के काउंटर पर रखे पैक';

  @override
  String get landingKitchenPackAltBlackPepper =>
      'NessBid काली मिर्च पाउडर का पैक';

  @override
  String get landingKitchenPackAltCardamom => 'NessBid इलायची पाउडर का पैक';

  @override
  String get landingKitchenPackAltCinnamon => 'NessBid दालचीनी पाउडर का पैक';

  @override
  String get landingKitchenPackAltClove => 'NessBid लौंग पाउडर का पैक';

  @override
  String get landingKitchenPackAltCumin => 'NessBid जीरा पाउडर का पैक';

  @override
  String get landingKitchenPackAltDryGinger => 'NessBid सोंठ पाउडर का पैक';

  @override
  String get landingKitchenPackAltKashmiriChilli =>
      'NessBid कश्मीरी लाल मिर्च पाउडर का पैक';

  @override
  String get landingKitchenTitle => 'भारतीय रसोई के पैक के लिए बना।';

  @override
  String get landingMetaDescription =>
      'पैकेटबंद खाना स्कैन करें और देखें कि यह आपके परिवार के हर सदस्य के लिए ठीक है या नहीं, कारणों के साथ। यह जानकारी है, चिकित्सकीय सलाह नहीं।';

  @override
  String get landingMetaTitle =>
      'SmartNutri AI – क्या यह पैकेटबंद खाना आपके परिवार के लिए सही है?';

  @override
  String get landingNavDemo => 'आज़माएँ';

  @override
  String get landingNavGoals => 'आपका लक्ष्य';

  @override
  String get landingNavHow => 'यह कैसे काम करता है';

  @override
  String get landingPortalWord => 'पारदर्शी';

  @override
  String get landingTrustAdviceBody =>
      'SmartNutri लेबल पढ़ने में आपकी मदद करता है। यह किसी बीमारी की पहचान या इलाज नहीं करता। अपनी डाइट के बारे में अपने डॉक्टर या डाइटिशियन से पूछें।';

  @override
  String get landingTrustAdviceTitle => 'यह जानकारी है, चिकित्सकीय सलाह नहीं';

  @override
  String get landingTrustBody =>
      'हर जवाब उन पोषण नियमों से आता है जिन्हें हम प्रकाशित करते हैं (देखें: हम स्कोर कैसे देते हैं)। AI सिर्फ़ कारण को सरल शब्दों में बताता है। वह जवाब कभी नहीं बदल सकता।';

  @override
  String get landingTrustIndiaBody =>
      'हम आपकी प्रोफ़ाइल और स्वास्थ्य डेटा मुंबई, भारत में रखते हैं। जो AI मॉडल स्वास्थ्य जानकारी देखते हैं, वे भारत में प्रोसेस होते हैं, और भेजने से पहले हम नाम हटा देते हैं। क्रैश रिपोर्ट और एनालिटिक्स को कभी स्वास्थ्य डेटा नहीं मिलता।';

  @override
  String get landingTrustIndiaTitle =>
      'आपका स्वास्थ्य डेटा भारत में रखा जाता है';

  @override
  String get landingTrustRulesLink => 'पढ़ें कि हम स्कोर कैसे देते हैं';

  @override
  String get landingTrustTitle1 => 'नियम तय करते हैं।';

  @override
  String get landingTrustTitle2 => 'AI सिर्फ़ समझाता है।';

  @override
  String landingTrustUnknownBody(String unknown) {
    return 'अगर किसी एलर्जी या डाइट जाँच के लिए सामग्री चाहिए और हम उसे साफ़ नहीं पढ़ पाते, तो जवाब “$unknown” होता है, कभी ठीक नहीं। अंदाज़े पर किसी एलर्जी को कभी ठीक नहीं कहा जाता।';
  }

  @override
  String get landingTrustUnknownTitle => 'अज्ञात का मतलब सुरक्षित नहीं';

  @override
  String get languageEn => 'English';

  @override
  String get languageHi => 'हिन्दी';

  @override
  String get languageLabel => 'भाषा';

  @override
  String get languageMr => 'मराठी';

  @override
  String get legalDraftNotice =>
      'मसौदा: लॉन्च से पहले एक वकील इस दस्तावेज़ की समीक्षा कर रहे हैं।';

  @override
  String get legalEnglishOnly =>
      'यह दस्तावेज़ अभी केवल अंग्रेज़ी में उपलब्ध है।';

  @override
  String get legalPrivacyDescription =>
      'SmartNutri AI भारत के DPDP अधिनियम, 2023 के तहत आपके परिवार का डेटा कैसे इकट्ठा, इस्तेमाल और सुरक्षित करता है।';

  @override
  String get legalPrivacyTitle => 'गोपनीयता सूचना';

  @override
  String get legalTermsDescription =>
      'SmartNutri AI के उपयोग की शर्तें। यह जानकारी है, चिकित्सकीय सलाह नहीं।';

  @override
  String get legalTermsTitle => 'उपयोग की शर्तें';

  @override
  String legalVersion(String version) {
    return 'संस्करण $version';
  }

  @override
  String get mealsLogAmountGrams => 'मात्रा ग्राम में';

  @override
  String mealsLogAmountInvalid(String max) {
    return '0 से ज़्यादा और $max तक की मात्रा डालें।';
  }

  @override
  String get mealsLogAmountServings => 'सर्विंग की संख्या';

  @override
  String get mealsLogCta => 'मैंने यह खाया';

  @override
  String mealsLogCtaFor(String name) {
    return 'मैंने यह खाया, $name';
  }

  @override
  String get mealsLogEatenAt => 'कब';

  @override
  String get mealsLogGrams => 'ग्राम';

  @override
  String get mealsLogMember => 'किसने खाया?';

  @override
  String get mealsLogNow => 'अभी';

  @override
  String get mealsLogPortion => 'कितना खाया?';

  @override
  String get mealsLogSave => 'सहेजें';

  @override
  String mealsLogSaved(String who) {
    return '$who के लिए दर्ज किया गया';
  }

  @override
  String get mealsLogSavedYou => 'आपके लिए दर्ज किया गया';

  @override
  String mealsLogServingSize(String grams) {
    return '1 सर्विंग = $grams ग्राम';
  }

  @override
  String get mealsLogServings => 'सर्विंग';

  @override
  String get mealsLogTitle => 'क्या खाया, दर्ज करें';

  @override
  String get mealsLogUndo => 'वापस लें';

  @override
  String get mealsLogUndone => 'लॉग से हटाया गया';

  @override
  String get mealsOnlineOnly =>
      'वेब पर दर्ज करने के लिए इंटरनेट चाहिए। ऑफ़लाइन कुछ भी सहेजा नहीं जाता।';

  @override
  String get mealsQueuedOffline =>
      'इस फ़ोन पर सहेजा गया। ऑनलाइन होते ही यह लॉग में जुड़ जाएगा।';

  @override
  String get mealsSyncFailed =>
      'कुछ चीज़ें लॉग में नहीं जुड़ पाईं। कृपया उन्हें फिर से दर्ज करें।';

  @override
  String get mealsSyncing => 'दर्ज की गई चीज़ें सिंक हो रही हैं…';

  @override
  String get membersAdd => 'परिवार का सदस्य जोड़ें';

  @override
  String membersAllergyChip(String allergen) {
    return '$allergen से एलर्जी';
  }

  @override
  String membersBorn(String year) {
    return 'जन्म वर्ष $year';
  }

  @override
  String get membersConsentWithdrawnNotice =>
      'स्वास्थ्य डेटा की सहमति बंद है। सहेजी गई एलर्जी और स्वास्थ्य स्थितियाँ अब भी उत्पादों की जाँच में इस्तेमाल होती हैं, लेकिन दोबारा सहमति देने तक नई नहीं सहेजी जा सकतीं।';

  @override
  String get membersEdit => 'बदलें';

  @override
  String get membersFormAllergenAdd => 'जोड़ें';

  @override
  String get membersFormAllergenInvalid =>
      'एलर्जी का नाम 2 से 40 अक्षरों का होना चाहिए।';

  @override
  String get membersFormAllergenLength => '2 से 40 अक्षर लिखें।';

  @override
  String get membersFormAllergenLimit =>
      'आप ज़्यादा से ज़्यादा 20 एलर्जी जोड़ सकते हैं।';

  @override
  String get membersFormAllergenOther => 'दूसरी एलर्जी';

  @override
  String get membersFormAllergens => 'एलर्जी';

  @override
  String get membersFormAllergensHelp => 'सूची में से चुनें, या खुद लिखें।';

  @override
  String get membersFormBirthYear => 'जन्म का वर्ष';

  @override
  String get membersFormBirthYearHelp =>
      'बच्चों और 2 साल से छोटे बच्चों की जाँच के लिए इस्तेमाल होता है।';

  @override
  String membersFormBirthYearInvalid(String year) {
    return '1900 से $year के बीच का वर्ष लिखें।';
  }

  @override
  String get membersFormCancel => 'रद्द करें';

  @override
  String membersFormClearAllergiesConfirm(String name) {
    return '$name की सारी एलर्जी हटाएँ? इन एलर्जी वाले उत्पादों पर उनके लिए चेतावनी नहीं दिखेगी।';
  }

  @override
  String get membersFormConditions => 'स्वास्थ्य स्थितियाँ';

  @override
  String get membersFormCustomAlerts => 'सामग्री अलर्ट';

  @override
  String get membersFormCustomAlertsHelp =>
      'लेबल पर ये मिलने पर हम इन्हें बताएँगे।';

  @override
  String get membersFormDiet => 'आहार';

  @override
  String get membersFormGoal => 'लक्ष्य (वैकल्पिक)';

  @override
  String get membersFormHealthFieldsNote =>
      'एलर्जी, स्वास्थ्य स्थितियाँ, लक्ष्य, ऊँचाई और वज़न केवल स्वास्थ्य डेटा के उपयोग की आपकी सहमति से सहेजे जाते हैं।';

  @override
  String get membersFormHeightCm => 'ऊँचाई (सेमी, वैकल्पिक)';

  @override
  String get membersFormHeightInvalid =>
      '30 से 250 सेमी के बीच ऊँचाई लिखें, या खाली छोड़ें।';

  @override
  String get membersFormName => 'नाम';

  @override
  String get membersFormNameInvalid => '40 अक्षरों तक का नाम लिखें।';

  @override
  String get membersFormNameRequired => 'नाम लिखें।';

  @override
  String get membersFormNotSet => 'तय नहीं';

  @override
  String membersFormNumberRange(String max, String min) {
    return '$min से $max के बीच की संख्या लिखें।';
  }

  @override
  String get membersFormRelation => 'रिश्ता';

  @override
  String get membersFormRelationRequired => 'रिश्ता चुनें।';

  @override
  String membersFormRemoveAllergy(String allergen) {
    return '$allergen हटाएँ';
  }

  @override
  String membersFormRemoveAllergyConfirm(String allergen, String name) {
    return '$name की एलर्जी की सूची से यह हटाएँ: $allergen? इसके बाद इसे रखने वाले उत्पादों पर उनके लिए चेतावनी नहीं दिखेगी।';
  }

  @override
  String get membersFormSave => 'सहेजें';

  @override
  String get membersFormSectionAbout => 'उनके बारे में';

  @override
  String get membersFormSectionGoalBody => 'लक्ष्य और शरीर';

  @override
  String get membersFormSectionHealth => 'सेहत और एलर्जी';

  @override
  String get membersFormSex => 'लिंग (वैकल्पिक)';

  @override
  String get membersFormWeightInvalid =>
      '2 से 300 किग्रा के बीच वज़न लिखें, या खाली छोड़ें।';

  @override
  String get membersFormWeightKg => 'वज़न (किग्रा, वैकल्पिक)';

  @override
  String get membersGoalBuildMuscle => 'मांसपेशियाँ बनाना';

  @override
  String get membersGoalBuildMuscleAdultsOnly =>
      'मांसपेशियाँ बनाना वयस्कों (18 वर्ष और उससे अधिक) का लक्ष्य है। इस सदस्य के लिए कोई दूसरा लक्ष्य चुनें।';

  @override
  String get membersGoalHealthyEating => 'बेहतर खाना';

  @override
  String get membersGoalWeightGain => 'वज़न बढ़ाना';

  @override
  String get membersGoalWeightLoss => 'वज़न घटाना';

  @override
  String get membersIncompleteBirthYear =>
      'प्रोफ़ाइल पूरी करने के लिए जन्म का वर्ष जोड़ें';

  @override
  String get membersLimitReached =>
      'आपके परिवार में 10 सदस्य हैं, इससे ज़्यादा नहीं जोड़ सकते।';

  @override
  String get membersRelationChild => 'बच्चा';

  @override
  String get membersRelationOther => 'अन्य';

  @override
  String get membersRelationParent => 'माता-पिता';

  @override
  String get membersRelationSelf => 'आप';

  @override
  String get membersRelationSpouse => 'जीवनसाथी';

  @override
  String get membersRemove => 'हटाएँ';

  @override
  String membersRemoveConfirm(String name) {
    return '$name को परिवार से हटाएँ?';
  }

  @override
  String get membersSaved => 'सहेजा गया';

  @override
  String get membersSexFemale => 'महिला';

  @override
  String get membersSexMale => 'पुरुष';

  @override
  String get membersSexOther => 'अन्य';

  @override
  String get membersTitle => 'परिवार';

  @override
  String get membersYouBadge => 'आप';

  @override
  String get methodologyBasedOn => 'आधार:';

  @override
  String get methodologyFoodDataBody =>
      'पैकेज्ड खाने के मान लेबल से आते हैं। सामान्य खाने का डेटा USDA FoodData Central (U.S. Department of Agriculture, Agricultural Research Service. FoodData Central. fdc.nal.usda.gov) से है, जो सार्वजनिक डोमेन में है। कटोरी के आकार ICMR-NIN के भारतीयों के लिए आहार दिशानिर्देश 2024 (अनुलग्नक I) के अनुसार हैं। कप पर आधारित कुछ रूपांतरण USDA के कप-वज़न से निकाले गए हैं और अनुमानित के रूप में चिह्नित हैं। गिलास और अन्य मान हमारा अपना संदर्भ सेट हैं, जिनकी डाइटीशियन समीक्षा लंबित है। जो मान पता नहीं है, उसे हम अज्ञात ही रखते हैं, अंदाज़ा नहीं लगाते। भारतीय व्यंजन SmartNutri उनकी सामग्री से गणना करता है और डाइटीशियन की समीक्षा लंबित है। जानकारी, चिकित्सा सलाह नहीं।';

  @override
  String get methodologyFoodDataTitle => 'खाद्य डेटा और घरेलू माप';

  @override
  String get methodologyIntro =>
      'SmartNutri हर पैक्ड खाने को उसके लेबल और परिवार के हर सदस्य की प्रोफ़ाइल से तय नियमों के अनुसार जाँचता है। AI सिर्फ़ नतीजा समझाता है, कभी तय नहीं करता। यह जानकारी है, चिकित्सकीय सलाह नहीं।';

  @override
  String get methodologyMetaDescription =>
      'SmartNutri परिवार के हर सदस्य के लिए पैकेटबंद खाने की जाँच कैसे करता है: तय नियम, उनकी सीमाएँ और स्रोत। यह जानकारी है, चिकित्सकीय सलाह नहीं।';

  @override
  String get methodologyPendingReview =>
      'ये सीमाएँ अभी काम चलाने के मान हैं और किसी चिकित्सक की समीक्षा बाकी है।';

  @override
  String get methodologyRuleAddedSugar => 'अतिरिक्त शर्करा';

  @override
  String get methodologyRuleAdult => 'वयस्क';

  @override
  String methodologyRuleAgeFrom(String n) {
    return '$n साल की उम्र से';
  }

  @override
  String get methodologyRuleAnimalOther => 'अन्य पशु उत्पाद';

  @override
  String get methodologyRuleAppliesTo => 'इन पर लागू';

  @override
  String get methodologyRuleArtificialSweetener => 'कृत्रिम मिठास';

  @override
  String get methodologyRuleAverage => 'औसत';

  @override
  String get methodologyRuleAvoidPctOfLimit => 'इससे ऊपर बचें, दैनिक सीमा का %';

  @override
  String get methodologyRuleAvoidSaltG => 'इससे ऊपर बचें, नमक (ग्राम)';

  @override
  String get methodologyRuleAvoidSugarsG => 'इससे ऊपर बचें, शर्करा (ग्राम)';

  @override
  String get methodologyRuleBeverage => 'पेय पदार्थ';

  @override
  String get methodologyRuleCarbs => 'कार्बोहाइड्रेट';

  @override
  String get methodologyRuleCardioHighIn => 'इनकी अधिकता पर भी संकेत';

  @override
  String get methodologyRuleCautionCarbsPerServingG =>
      'इससे ऊपर सावधानी, प्रति सर्विंग कार्ब (ग्राम)';

  @override
  String get methodologyRuleCautionEnergyKcal =>
      'इससे ऊपर सावधानी, ऊर्जा (किलो कैलोरी)';

  @override
  String get methodologyRuleCautionNutriscore =>
      'इन Nutri-Score ग्रेड पर सावधानी';

  @override
  String get methodologyRuleCautionPctOfLimit =>
      'इससे ऊपर सावधानी, दैनिक सीमा का %';

  @override
  String get methodologyRuleCautionSaltG => 'इससे ऊपर सावधानी, नमक (ग्राम)';

  @override
  String get methodologyRuleCautionSugarsG =>
      'इससे ऊपर सावधानी, शर्करा (ग्राम)';

  @override
  String get methodologyRuleChildMaxAge => 'बच्चा, इस उम्र से कम';

  @override
  String get methodologyRuleChildSaltGByMinAge =>
      'उम्र के अनुसार बच्चों की नमक सीमा (ग्राम)';

  @override
  String get methodologyRuleChildStatus => 'बच्चों के लिए स्थिति';

  @override
  String get methodologyRuleChildSugarGByMinAge =>
      'उम्र के अनुसार बच्चों की शर्करा सीमा (ग्राम)';

  @override
  String get methodologyRuleContains => 'इसमें है';

  @override
  String get methodologyRuleDairy => 'डेयरी';

  @override
  String get methodologyRuleDefault => 'डिफ़ॉल्ट';

  @override
  String get methodologyRuleDrink => 'पेय';

  @override
  String get methodologyRuleEnergy => 'ऊर्जा';

  @override
  String get methodologyRuleExclude => 'गिना नहीं जाता';

  @override
  String get methodologyRuleFat => 'वसा';

  @override
  String get methodologyRuleFatG => 'वसा (ग्राम)';

  @override
  String get methodologyRuleFemale => 'महिला';

  @override
  String get methodologyRuleFood => 'खाना';

  @override
  String get methodologyRuleFreeSugarDailyLimitG =>
      'उम्र के अनुसार दैनिक अतिरिक्त शर्करा सीमा (ग्राम)';

  @override
  String get methodologyRuleGoodProteinGPer100kcal =>
      'अच्छा प्रोटीन, ग्राम प्रति 100 किलो कैलोरी';

  @override
  String get methodologyRuleGrade => 'ग्रेड';

  @override
  String get methodologyRuleHighProteinMinEnergyPct =>
      'अधिक प्रोटीन, ऊर्जा का कम से कम %';

  @override
  String get methodologyRuleInfant => 'शिशु';

  @override
  String get methodologyRuleInfantMaxAge => 'शिशु, इस उम्र से कम';

  @override
  String get methodologyRuleInfantStatus => 'शिशुओं के लिए स्थिति';

  @override
  String get methodologyRuleJainExclusions => 'जैन आहार में वर्जित';

  @override
  String get methodologyRuleLight => 'हल्की गतिविधि';

  @override
  String get methodologyRuleLowFatMaxG => 'कम वसा, अधिकतम (ग्राम)';

  @override
  String get methodologyRuleLowSodiumMaxMg => 'कम सोडियम, अधिकतम (मि.ग्रा.)';

  @override
  String get methodologyRuleLowSugarMaxG => 'कम शर्करा, अधिकतम (ग्राम)';

  @override
  String get methodologyRuleMaida => 'मैदा';

  @override
  String get methodologyRuleMale => 'पुरुष';

  @override
  String get methodologyRuleMax => 'अधिकतम';

  @override
  String get methodologyRuleMaxAge => 'इस उम्र से कम';

  @override
  String get methodologyRuleMaxPoints => 'अधिकतम अंक';

  @override
  String get methodologyRuleMin => 'न्यूनतम';

  @override
  String get methodologyRuleMinors => '18 से कम उम्र';

  @override
  String get methodologyRuleModerate => 'मध्यम गतिविधि';

  @override
  String get methodologyRuleMsg => 'एमएसजी';

  @override
  String get methodologyRuleNearPct => 'सीमा के करीब, %';

  @override
  String get methodologyRuleOtherProteinTerms => 'अन्य प्रोटीन के नाम';

  @override
  String get methodologyRulePalmOil => 'पाम तेल';

  @override
  String get methodologyRulePossible => 'इसमें हो सकता है';

  @override
  String get methodologyRuleProtein => 'प्रोटीन';

  @override
  String get methodologyRuleProteinAmountShortfallPct =>
      'प्रोटीन दावे में अनुमत कमी (%)';

  @override
  String get methodologyRuleProteinMinAge => 'प्रोटीन गाइड इस उम्र से';

  @override
  String get methodologyRuleRefinedSugarTerms => 'रिफाइंड चीनी के नाम';

  @override
  String get methodologyRuleRounding => 'पूर्णांक';

  @override
  String get methodologyRuleSaltG => 'नमक (ग्राम)';

  @override
  String get methodologyRuleSatFatG => 'संतृप्त वसा (ग्राम)';

  @override
  String get methodologyRuleSedentary => 'ज़्यादातर बैठना';

  @override
  String get methodologyRuleSourceOfProteinMinEnergyPct =>
      'प्रोटीन का स्रोत, ऊर्जा का कम से कम %';

  @override
  String get methodologyRuleSugarFreeMaxG => 'शुगर फ्री, अधिकतम (ग्राम)';

  @override
  String get methodologyRuleSugarG => 'शर्करा (ग्राम)';

  @override
  String get methodologyRuleSugarsG => 'शर्करा (ग्राम)';

  @override
  String get methodologyRuleSuspectMinProteinG =>
      'सप्लीमेंट का संकेत देने वाला प्रोटीन प्रति 100 ग्राम';

  @override
  String get methodologyRuleSuspectProteinWords => 'प्रोटीन के शब्द';

  @override
  String get methodologyRuleSuspectTerms => 'सप्लीमेंट के शब्द';

  @override
  String get methodologyRuleSuspectWholeFoodCategories =>
      'प्राकृतिक भोजन की श्रेणियाँ';

  @override
  String get methodologyRuleSuspectWholeFoodTerms => 'प्राकृतिक भोजन के शब्द';

  @override
  String get methodologyRuleTerms => 'सामग्री के नाम';

  @override
  String get methodologyRuleUnrefinedSugarExcludes =>
      'रिफाइंड चीनी नहीं गिने जाते';

  @override
  String get methodologyRuleVery => 'बहुत सक्रिय';

  @override
  String get methodologyRuleWeeks => 'सप्ताह';

  @override
  String get methodologyRuleWheyTerms => 'व्हे के नाम';

  @override
  String get methodologySectionAllergensDescription =>
      'हम हर एलर्जी वाले तत्व के सामग्री-नाम और पैक पर लिखी एलर्जी की जानकारी देखते हैं। अगर सामग्री पढ़ी न जा सके, तो हम कहते हैं कि लेबल स्पष्ट नहीं है, कभी ठीक नहीं कहते।';

  @override
  String get methodologySectionAllergensTitle => 'एलर्जी वाले तत्व';

  @override
  String get methodologySectionBloodSugarDescription =>
      'ब्लड शुगर पर ध्यान रखने वाले सदस्यों (डायबिटीज़, प्रीडायबिटीज़ या PCOS) के लिए हम ज़्यादा चीनी, प्रति सर्विंग ज़्यादा कार्बोहाइड्रेट, और ज़्यादा नमक या संतृप्त वसा वाले उत्पाद बताते हैं।';

  @override
  String get methodologySectionBloodSugarTitle => 'ब्लड शुगर';

  @override
  String get methodologySectionBuildMuscleDescription =>
      'मांसपेशियाँ बनाना चाहने वाले वयस्क सदस्यों (18 वर्ष और उससे अधिक) के लिए हम कैलोरी के हिसाब से अच्छे प्रोटीन वाले उत्पाद बताते हैं। यह लक्ष्य कभी सावधानी या बचें नहीं जोड़ता, और 18 साल से कम उम्र के सदस्यों के लिए इसे चुना नहीं जा सकता। फ़ूड लॉग में, जिन वयस्कों का वज़न दर्ज है, उन्हें शरीर के वज़न के आधार पर रोज़ के प्रोटीन की एक गाइड दिखती है। अगर आपको किडनी की बीमारी है, तो ज़्यादा प्रोटीन खाने से पहले अपने डॉक्टर से पूछें।';

  @override
  String get methodologySectionBuildMuscleTitle => 'मांसपेशियाँ बनाना';

  @override
  String get methodologySectionChildDescription =>
      'बच्चों के लिए हम 100 ग्राम या एक सर्विंग की चीनी को उनकी उम्र की दैनिक चीनी सीमा से मिलाते हैं।';

  @override
  String get methodologySectionChildTitle => 'बच्चे';

  @override
  String get methodologySectionClaimsDescription =>
      'हम \"शुगर फ्री\" या \"हाई प्रोटीन\" जैसे दावों को लेबल के मानों और FSSAI की सीमाओं से मिलाकर जाँचते हैं।';

  @override
  String get methodologySectionClaimsTitle => 'पैक के आगे लिखे दावे';

  @override
  String get methodologySectionCustomAlertsDescription =>
      'वे सामग्रियाँ जिनके बारे में सदस्य ने बताने को कहा है, जैसे पाम तेल या मैदा। ये पसंद हैं, इसलिए इनका कोई स्रोत नहीं है।';

  @override
  String get methodologySectionCustomAlertsTitle => 'आपके सामग्री अलर्ट';

  @override
  String get methodologySectionDailyLimitsDescription =>
      'फ़ूड लॉग में हम हर सदस्य के लिए एक दिन में दर्ज चीनी और नमक जोड़ते हैं और कुल मात्रा को उनकी उम्र की दैनिक सीमा से मिलाते हैं। प्रोटीन को दैनिक लक्ष्य की ओर प्रगति के रूप में दिखाया जाता है। लेबल पर कुल चीनी लिखी होती है, सिर्फ़ ऊपर से डाली गई चीनी नहीं, इसलिए यह ज़रूरत से ज़्यादा चेतावनी दे सकता है।';

  @override
  String get methodologySectionDailyLimitsTitle => 'दैनिक सीमाएँ';

  @override
  String get methodologySectionDietDescription =>
      'हम ऐसी सामग्री ढूँढ़ते हैं जो सदस्य के आहार (शाकाहारी, अंडाहारी, वीगन या जैन) से मेल न खाए, और पैक पर हरा या भूरा निशान देखते हैं।';

  @override
  String get methodologySectionDietTitle => 'आहार';

  @override
  String get methodologySectionEnergyTargetsDescription =>
      'आपकी दैनिक गाइड एक अनुमान है। हम उम्र, लिंग, ऊँचाई और वज़न से मिफ़्लिन-सेंट जिओर समीकरण लेते हैं, उसे गतिविधि के स्तर से गुणा करते हैं, चुने गए लक्ष्य के लिए हल्का बदलाव करते हैं, और नतीजे से प्रोटीन, वसा और कार्ब्स तय करते हैं। न्यूनतम सीमाएँ और गति की सीमाएँ हमेशा लागू रहती हैं। हर मान चिकित्सक की समीक्षा के लिए लंबित है। यह जानकारी है, चिकित्सा सलाह नहीं।';

  @override
  String get methodologySectionEnergyTargetsTitle =>
      'हम दैनिक गाइड कैसे तय करते हैं';

  @override
  String get methodologySectionHighInDescription =>
      'जब किसी पोषक तत्व की मात्रा प्रति 100 ग्राम या 100 मि.ली. इन सीमाओं के बराबर या उनसे ज़्यादा हो, तो उत्पाद को उस तत्व में अधिक बताया जाता है।';

  @override
  String get methodologySectionHighInTitle =>
      'चीनी, वसा, संतृप्त वसा या नमक अधिक';

  @override
  String get methodologySectionHypertensionDescription =>
      'हाई ब्लड प्रेशर वाले सदस्यों के लिए हम ज़्यादा नमक वाले उत्पाद बताते हैं।';

  @override
  String get methodologySectionHypertensionTitle => 'ब्लड प्रेशर';

  @override
  String get methodologySectionInfantDescription =>
      'शिशुओं और छोटे बच्चों के लिए हम अतिरिक्त चीनी, अतिरिक्त नमक, शहद और कैफ़ीन, और ज़्यादा चीनी या नमक बताते हैं।';

  @override
  String get methodologySectionInfantTitle => 'शिशु और छोटे बच्चे';

  @override
  String get methodologySectionNutriscore2023Description =>
      'हम लेबल से न्यूट्री-स्कोर ग्रेड निकालते हैं, इस तरीके के 2023 के अपडेट के अनुसार। इसकी गणना SmartNutri करता है; यह FSSAI रेटिंग नहीं है।';

  @override
  String get methodologySectionNutriscore2023Title =>
      'न्यूट्री-स्कोर (SmartNutri द्वारा गणना)';

  @override
  String get methodologySectionSupplementsDescription =>
      'प्रोटीन पाउडर, व्हे और दूसरे सप्लीमेंट को कोई न्यूट्री-स्कोर ग्रेड नहीं मिलता और इन्हें कभी विकल्प के रूप में नहीं सुझाया जाता। फिर भी हम एलर्जी, आहार, दावे और हर सदस्य के नियम जाँचते हैं, और बच्चों व किशोरों के लिए सावधानी जोड़ते हैं (2 साल से छोटे बच्चों के लिए बचें)। जब लेबल पर व्हे या प्रोटीन आइसोलेट लिखा हो, या 100 ग्राम में 50 ग्राम या उससे ज़्यादा प्रोटीन हो, तो पुष्टि स्क्रीन पूछती है कि क्या यह सप्लीमेंट है, और ऐसे उत्पाद 18 साल से कम उम्र के सदस्यों के लिए प्रोटीन के क्रम वाले नतीजों में नहीं दिखाए जाते।';

  @override
  String get methodologySectionSupplementsTitle => 'सप्लीमेंट';

  @override
  String get methodologySectionWeightLossDescription =>
      'वज़न घटा रहे सदस्यों के लिए हम ज़्यादा कैलोरी वाले उत्पाद और कम न्यूट्री-स्कोर ग्रेड बताते हैं, और वयस्कों (18 वर्ष और उससे अधिक) के लिए कैलोरी के हिसाब से अच्छे प्रोटीन वाले उत्पाद भी बताते हैं।';

  @override
  String get methodologySectionWeightLossTitle => 'वज़न घटाना';

  @override
  String get methodologySourcesTitle => 'स्रोत';

  @override
  String get methodologyTitle => 'हम कैसे जाँचते हैं';

  @override
  String get methodologyUnavailable =>
      'हम अभी जाँच के नियम लोड नहीं कर पाए। कृपया थोड़ी देर बाद फिर से कोशिश करें।';

  @override
  String get methodologyUrlUnverified => 'लिंक की अभी जाँच नहीं हुई है';

  @override
  String get methodologyValues => 'नियम के मान';

  @override
  String methodologyVersion(String version) {
    return 'नियम संस्करण $version';
  }

  @override
  String modesCurrent(String mode) {
    return 'मौजूदा मोड: $mode';
  }

  @override
  String get modesMore => 'और';

  @override
  String get modesMoreTitle => 'और';

  @override
  String get modesNameAllergyDiet => 'एलर्जी या डाइट';

  @override
  String get modesNameEatBetter => 'बेहतर खाना';

  @override
  String get modesNameFamily => 'परिवार';

  @override
  String get modesNameGym => 'जिम और फ़िटनेस';

  @override
  String get modesNameHealthCondition => 'स्वास्थ्य स्थिति';

  @override
  String get modesNameWeightLoss => 'वज़न घटाना';

  @override
  String get modesSameChecks =>
      'हर मोड में स्कैन, नतीजे और एलर्जी जाँच एक जैसी रहती हैं।';

  @override
  String modesSwitchTo(String mode) {
    return '$mode पर जाएँ';
  }

  @override
  String get modesSwitcherLabel => 'मोड';

  @override
  String get navCompare => 'तुलना';

  @override
  String get navDiary => 'डायरी';

  @override
  String get navFamily => 'परिवार';

  @override
  String get navHistory => 'इतिहास';

  @override
  String get navHome => 'होम';

  @override
  String get navHowWeScore => 'हम स्कोर कैसे देते हैं';

  @override
  String get navLabel => 'मुख्य मेनू';

  @override
  String get navMore => 'और';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get navProtein => 'प्रोटीन';

  @override
  String get navScan => 'स्कैन';

  @override
  String get navSearch => 'खोजें';

  @override
  String get navYouAndMore => 'आप और बाकी';

  @override
  String get notfoundGoToLabel =>
      'हम इस उत्पाद को अभी नहीं जानते — इसके लेबल की फ़ोटो लें';

  @override
  String get nutrientCarbsG => 'कार्बोहाइड्रेट';

  @override
  String get nutrientEnergyKcal => 'ऊर्जा (कैलोरी)';

  @override
  String get nutrientFatG => 'वसा';

  @override
  String get nutrientProteinG => 'प्रोटीन';

  @override
  String get nutrientSalt => 'नमक';

  @override
  String get nutrientSatFat => 'संतृप्त वसा';

  @override
  String get nutrientServingSizeG => 'सर्विंग का आकार';

  @override
  String get nutrientSodiumMg => 'सोडियम';

  @override
  String get nutrientSugarsG => 'शर्करा (चीनी)';

  @override
  String get nutriscoreCalculatedBy =>
      'Nutri-Score की गणना SmartNutri ने की है';

  @override
  String get nutriscoreInsufficientData =>
      'Nutri-Score की गणना के लिए लेबल पर पर्याप्त जानकारी नहीं है।';

  @override
  String get nutriscoreNotScoredSupplement =>
      'सप्लीमेंट के लिए न्यूट्री-स्कोर की गणना नहीं की जाती।';

  @override
  String get policyOpenFailed => 'पेज नहीं खुल सका। कृपया फिर से कोशिश करें।';

  @override
  String get productClaimsHeading =>
      'लेबल पर किए गए दावे, SmartNutri द्वारा जाँचे गए';

  @override
  String productLabelSays(String claim) {
    return 'लेबल पर लिखा है: $claim';
  }

  @override
  String get productMetaDescription =>
      'इस पैकेट वाले खाद्य पदार्थ की पोषण जानकारी, SmartNutri द्वारा गणना किया गया Nutri-Score और सामग्री। जानकारी, चिकित्सकीय सलाह नहीं।';

  @override
  String productMetaTitle(String name) {
    return '$name – पोषण जानकारी | SmartNutri';
  }

  @override
  String get productNotFoundBody =>
      'बारकोड नंबर जाँचें। आप साइन इन करके लेबल की फ़ोटो लेकर यह उत्पाद जोड़ भी सकते हैं।';

  @override
  String get productPublicCta => 'अपने परिवार के लिए जाँचें';

  @override
  String get profileBody =>
      'आपके खाते, भाषा और गोपनीयता की सेटिंग्स यहाँ होंगी।';

  @override
  String get profileComingSoonBody =>
      'भाषा, गोपनीयता और खाते की सेटिंग्स यहाँ दिखेंगी।';

  @override
  String get profileComingSoonTitle => 'सेटिंग्स जल्द आ रही हैं';

  @override
  String get profileGiveConsent => 'सहमति दें';

  @override
  String get profileGroupAccount => 'खाता';

  @override
  String get profileGroupDanger => 'जोखिम वाला हिस्सा';

  @override
  String get profileGroupPreferences => 'पसंद';

  @override
  String get profileGroupPrivacy => 'गोपनीयता';

  @override
  String get profileHubConsents => 'सहमतियाँ';

  @override
  String get profileHubConsentsBody =>
      'आपने किस बात की सहमति दी है, और उसे बदलना';

  @override
  String get profileHubFeatures => 'सभी सुविधाएँ';

  @override
  String get profileHubPrivacyTerms => 'गोपनीयता और शर्तें';

  @override
  String get profileHubQuickAdd => 'झटपट जोड़ें';

  @override
  String get profileHubSettings => 'सेटिंग्स';

  @override
  String get profilePrivacyTitle => 'गोपनीयता और सहमति';

  @override
  String get profileTitle => 'प्रोफ़ाइल';

  @override
  String get proteinComparePriceScoop => 'प्रति स्कूप कीमत';

  @override
  String get proteinCompareProtein100kcal => 'प्रति 100 kcal प्रोटीन';

  @override
  String get proteinCompareProteinServing => 'प्रति सर्विंग प्रोटीन';

  @override
  String get proteinCompareSugar => 'शर्करा';

  @override
  String proteinGuide(String per_kg, String target) {
    return 'रोज़ाना प्रोटीन गाइड: $target ग्राम, प्रति किलो $per_kg ग्राम पर आधारित। यह जानकारी है, चिकित्सकीय सलाह नहीं।';
  }

  @override
  String proteinGuideAdjusted(String per_kg, String target) {
    return 'दैनिक प्रोटीन गाइड: $target ग्राम, समायोजित वज़न के प्रति किग्रा $per_kg ग्राम के आधार पर। यह जानकारी है, चिकित्सा सलाह नहीं।';
  }

  @override
  String proteinGuideLean(String per_kg, String target) {
    return 'दैनिक प्रोटीन गाइड: $target ग्राम, लीन मास के प्रति किग्रा $per_kg ग्राम के आधार पर। यह जानकारी है, चिकित्सा सलाह नहीं।';
  }

  @override
  String get proteinKidneyNote =>
      'अगर आपको किडनी की बीमारी है, तो ज़्यादा प्रोटीन खाने से पहले डॉक्टर से पूछें।';

  @override
  String proteinLeftToday(String left) {
    return 'आज $left ग्राम बाकी';
  }

  @override
  String get proteinNoTarget =>
      'अभी रोज़ाना प्रोटीन गाइड नहीं है। देखने के लिए वयस्क का वज़न और जन्म वर्ष जोड़ें।';

  @override
  String get proteinNotOnLabel => 'लेबल पर नहीं है';

  @override
  String get proteinPackSizeLabel => 'पैक का आकार (ग्राम)';

  @override
  String get proteinPer100g => 'प्रति 100 ग्राम प्रोटीन';

  @override
  String get proteinPer100kcal => 'प्रति 100 kcal प्रोटीन';

  @override
  String get proteinPerServing => 'प्रति सर्विंग प्रोटीन';

  @override
  String get proteinPriceLabel => 'पैक की कीमत';

  @override
  String get proteinPriceNote =>
      'आप जो कीमत लिखते हैं वह सिर्फ़ इसी स्क्रीन पर इस्तेमाल होती है और कभी सहेजी नहीं जाती।';

  @override
  String get proteinPricePerScoop => 'प्रति स्कूप कीमत';

  @override
  String proteinProgress(String target, String total) {
    return '$target ग्राम में से $total ग्राम';
  }

  @override
  String get proteinSortHigher => 'ज़्यादा प्रोटीन';

  @override
  String get proteinSwapsEmpty =>
      'इस तरह का ज़्यादा प्रोटीन वाला विकल्प नहीं मिला।';

  @override
  String get proteinSwapsNoneLogged =>
      'आज कुछ खाना दर्ज करें, हम उसके लिए ज़्यादा प्रोटीन वाले विकल्प सुझाएँगे।';

  @override
  String get proteinSwapsTitle => 'ज़्यादा प्रोटीन वाले विकल्प';

  @override
  String get proteinTitle => 'प्रोटीन';

  @override
  String reasonAddedSugars(String ingredients) {
    return 'इसमें अतिरिक्त शर्करा मिलाई गई है: $ingredients।';
  }

  @override
  String get reasonAgeUnknown =>
      'इस सदस्य का जन्म वर्ष जोड़ें: यह भोजन शायद छोटे बच्चों या शिशुओं के लिए उपयुक्त न हो।';

  @override
  String reasonAllergenContains(String allergen) {
    return 'इसमें $allergen है, जो आपकी बचने वाली सूची में है।';
  }

  @override
  String reasonAllergenIngredientsUnverified(String allergen) {
    return 'ये सामग्री एक सार्वजनिक डेटाबेस से ली गई है और पैक से मिलाई नहीं गई है। लेबल पर $allergen की जाँच कर लें।';
  }

  @override
  String reasonAllergenMayContain(String allergen) {
    return 'इसमें $allergen हो सकता है, जो आपकी बचने वाली सूची में है।';
  }

  @override
  String reasonAllergenUnknown(String allergen) {
    return 'हम यह नहीं बता सकते कि इसमें $allergen है या नहीं।';
  }

  @override
  String reasonAllergenUnrecognised(String allergen) {
    return 'हम लेबल पर केवल \"$allergen\" शब्द ही खोज सकते हैं। सामग्री खुद भी जाँच लें।';
  }

  @override
  String reasonCarbsPerServingHigh(String basis, String carbs_g) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'per_serving': 'प्रति सर्विंग',
      'other': 'प्रति 100 ग्राम/मि.ली.',
    });
    return '$_temp0 $carbs_g ग्राम कार्बोहाइड्रेट। यह शायद आपकी स्थिति के लिए उपयुक्त न हो; अपने डॉक्टर से पूछें।';
  }

  @override
  String reasonCardioRiskHighIn(String high_in) {
    return 'इसमें $high_in अधिक है। ब्लड शुगर पर ध्यान रखने वाले लोगों को अक्सर इन्हें सीमित करने की सलाह दी जाती है; अपने डॉक्टर से पूछें।';
  }

  @override
  String get reasonChildCaffeine =>
      'इसमें कैफ़ीन है, जो बच्चों के लिए अनुशंसित नहीं है।';

  @override
  String reasonChildSaltHigh(String salt_g) {
    return 'प्रति 100 ग्राम/मि.ली. $salt_g ग्राम नमक बच्चे के लिए अधिक है।';
  }

  @override
  String reasonChildSugarHigh(String basis, String limit_g, String pct) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'per_serving': 'एक सर्विंग में',
      'other': '100 ग्राम/मि.ली. में',
    });
    return '$_temp0 बच्चे की दैनिक चीनी सीमा (लगभग $limit_g ग्राम प्रतिदिन) का $pct% है। यह बच्चे के लिए अधिक है।';
  }

  @override
  String reasonChildSugarModerate(String basis, String limit_g, String pct) {
    String _temp0 = intl.Intl.selectLogic(basis, {
      'per_serving': 'एक सर्विंग में',
      'other': '100 ग्राम/मि.ली. में',
    });
    return '$_temp0 बच्चे की दैनिक चीनी सीमा (लगभग $limit_g ग्राम प्रतिदिन) का $pct% है। यह बच्चे के लिए थोड़ा अधिक है।';
  }

  @override
  String reasonConditionUnrecognised(String condition) {
    return '\"$condition\" के लिए हमारे पास अभी मार्गदर्शन उपलब्ध नहीं है।';
  }

  @override
  String reasonCustomAlert(String alert, String ingredients) {
    return 'इसमें $alert है: $ingredients।';
  }

  @override
  String reasonCustomAlertUnknown(String alerts) {
    return 'इन अलर्ट की जाँच नहीं हो सकी: $alerts।';
  }

  @override
  String reasonDietIngredientsUnverified(String diet) {
    return 'ये सामग्री एक सार्वजनिक डेटाबेस से ली गई है और पैक से मिलाई नहीं गई है। लेबल देखकर जाँच लें कि यह $diet आहार के अनुकूल है या नहीं।';
  }

  @override
  String reasonDietUnknown(String diet) {
    return 'हम यह नहीं बता सकते कि यह $diet आहार के अनुकूल है या नहीं।';
  }

  @override
  String reasonDietViolation(String diet, String ingredients) {
    return 'यह शायद $diet आहार के अनुरूप न हो: $ingredients।';
  }

  @override
  String reasonEnergyDense(String energy_kcal) {
    return 'यह ऊर्जा से भरपूर (अधिक कैलोरी वाला) भोजन है (प्रति 100 ग्राम/मि.ली. $energy_kcal किलो कैलोरी)। कम मात्रा लेने पर विचार करें।';
  }

  @override
  String get reasonGoodProteinDensity =>
      'अपनी कैलोरी के हिसाब से अच्छी मात्रा में प्रोटीन।';

  @override
  String reasonHiddenSugars(String ingredients) {
    return 'इसमें अन्य नामों से लिखी गई शर्कराएँ हैं: $ingredients।';
  }

  @override
  String get reasonInfantAddedSalt =>
      'इसमें अतिरिक्त नमक है, जो 2 साल से छोटे बच्चों के लिए अनुशंसित नहीं है।';

  @override
  String get reasonInfantAddedSugar =>
      'इसमें अतिरिक्त चीनी है, जो 2 साल से छोटे बच्चों के लिए अनुशंसित नहीं है।';

  @override
  String get reasonInfantCaffeine =>
      'इसमें कैफ़ीन है, जो 2 साल से छोटे बच्चों के लिए अनुशंसित नहीं है।';

  @override
  String get reasonInfantHoney =>
      'इसमें शहद है, जो 1 साल से छोटे शिशुओं को नहीं देना चाहिए। इससे बड़े छोटे बच्चों के लिए अपने डॉक्टर से पूछें।';

  @override
  String reasonInfantSaltHigh(String salt_g) {
    return 'प्रति 100 ग्राम/मि.ली. $salt_g ग्राम नमक 2 साल से छोटे बच्चे के लिए अधिक है।';
  }

  @override
  String reasonInfantSugarHigh(String sugars_g) {
    return 'प्रति 100 ग्राम/मि.ली. $sugars_g ग्राम चीनी 2 साल से छोटे बच्चे के लिए अधिक है।';
  }

  @override
  String get reasonIngredientsMissing =>
      'सामग्री की सूची पढ़ी नहीं जा सकी, इसलिए कुछ जाँचें नहीं हो सकीं।';

  @override
  String reasonMisleadingSugarClaim(String claim) {
    return 'पैक पर \"$claim\" लिखा है, लेकिन लेबल की जानकारी इस दावे का समर्थन नहीं करती।';
  }

  @override
  String reasonNutrientMissing(String nutrient) {
    return 'लेबल पर $nutrient की जानकारी नहीं है, इसलिए यह जाँच नहीं हो सकी।';
  }

  @override
  String reasonNutriscoreLow(String grade) {
    return 'Nutri-Score $grade कुल पोषण गुणवत्ता कम होने का संकेत देता है।';
  }

  @override
  String reasonSaltHigh(String salt_g) {
    return 'नमक अधिक है: प्रति 100 ग्राम/मि.ली. $salt_g ग्राम।';
  }

  @override
  String reasonSaltModerate(String salt_g) {
    return 'नमक मध्यम है: प्रति 100 ग्राम/मि.ली. $salt_g ग्राम।';
  }

  @override
  String reasonSodiumAdditives(String ingredients) {
    return 'इसमें सोडियम वाले योजक हैं: $ingredients।';
  }

  @override
  String reasonSugarHigh(String sugars_g) {
    return 'चीनी अधिक है: प्रति 100 ग्राम/मि.ली. $sugars_g ग्राम।';
  }

  @override
  String reasonSugarModerate(String sugars_g) {
    return 'चीनी मध्यम है: प्रति 100 ग्राम/मि.ली. $sugars_g ग्राम।';
  }

  @override
  String get reasonSupplementChild =>
      'यह एक सप्लीमेंट है, जो बच्चों और किशोरों के लिए अनुशंसित नहीं है। पहले अपने डॉक्टर से पूछें।';

  @override
  String get reasonSupplementInfant =>
      'यह एक सप्लीमेंट है, जो 2 साल से छोटे बच्चों के लिए अनुशंसित नहीं है।';

  @override
  String get reasonVariantCustomAlertFlagOnly =>
      'उत्पाद की जानकारी के अनुसार इसमें स्वीटनर हैं।';

  @override
  String reasonVariantDietViolationMarkOnly(String diet) {
    return 'पैक पर भूरे रंग का मांसाहारी निशान है, इसलिए यह शायद $diet आहार के अनुरूप न हो।';
  }

  @override
  String reasonVariantNutrientMissingLowConfidence(String nutrient) {
    return 'लेबल पर $nutrient साफ़ नहीं पढ़ा जा सका, इसलिए यह जाँच नहीं हो सकी।';
  }

  @override
  String get recipesAddIngredient => 'सामग्री जोड़ें';

  @override
  String get recipesCookedWeight => 'पकने के बाद का वज़न (ग्राम)';

  @override
  String get recipesCookedWeightTip =>
      'सबसे सही नतीजे के लिए पकाने के बाद बर्तन का वज़न करें।';

  @override
  String get recipesDelete => 'रेसिपी हटाएँ';

  @override
  String get recipesDeleteConfirm =>
      'यह रेसिपी हटाएँ? जो भोजन आप पहले दर्ज कर चुके हैं, उनके मान वैसे ही रहेंगे।';

  @override
  String get recipesEmpty => 'अभी कोई रेसिपी नहीं है';

  @override
  String get recipesIncomplete =>
      'कुछ सामग्री में यह मान नहीं दिया है, इसलिए असली मात्रा ज़्यादा हो सकती है।';

  @override
  String get recipesIngredientUnavailable =>
      'यह सामग्री हटा दी गई है। रेसिपी सहेजने के लिए इसे बदलें।';

  @override
  String get recipesIngredients => 'सामग्री';

  @override
  String get recipesLogServing => 'एक सर्विंग दर्ज करें';

  @override
  String get recipesName => 'रेसिपी का नाम';

  @override
  String get recipesPer100g => 'प्रति 100 ग्राम';

  @override
  String get recipesPerServing => 'प्रति सर्विंग';

  @override
  String get recipesSave => 'रेसिपी सेव करें';

  @override
  String get recipesSaved => 'रेसिपी सहेज ली';

  @override
  String get recipesServings => 'सर्विंग की संख्या';

  @override
  String get recipesTitle => 'रेसिपी';

  @override
  String get reportButton => 'समस्या बताएँ';

  @override
  String get reportCaffeine => 'इसमें कैफ़ीन है';

  @override
  String get reportNoteHint =>
      'कृपया निजी या स्वास्थ्य से जुड़ी जानकारी न लिखें।';

  @override
  String get reportNoteLabel => 'और बताएँ (वैकल्पिक)';

  @override
  String get reportReasonLabel => 'क्या गलत है?';

  @override
  String get reportReasonOther => 'कुछ और';

  @override
  String get reportReasonWrongIngredients => 'सामग्री गलत है';

  @override
  String get reportReasonWrongProduct => 'यह कोई दूसरा उत्पाद है';

  @override
  String get reportReasonWrongValues => 'पोषण के मान गलत हैं';

  @override
  String get reportSubmit => 'रिपोर्ट भेजें';

  @override
  String get reportSweeteners => 'इसमें मिठास देने वाले पदार्थ हैं';

  @override
  String get reportThanks =>
      'धन्यवाद। हम इस उत्पाद की जानकारी की समीक्षा करेंगे।';

  @override
  String get reportTitle => 'इस उत्पाद की जानकारी में क्या गलत है?';

  @override
  String get resultFactsLabel => 'उत्पाद की जानकारी';

  @override
  String get resultFamilyTitle => 'आपके परिवार के लिए';

  @override
  String resultForMember(String name) {
    return '$name के लिए';
  }

  @override
  String resultGrade(String grade) {
    return 'न्यूट्री-स्कोर $grade';
  }

  @override
  String get resultHighInTitle => 'इनमें अधिक';

  @override
  String get resultIngredients => 'सामग्री';

  @override
  String get resultLoadingTitle => 'आपके परिवार के लिए जाँच रहे हैं…';

  @override
  String get resultMembersTitle => 'आपके परिवार के लिए';

  @override
  String get resultMoreActions => 'और विकल्प';

  @override
  String get resultNoIngredients => 'सामग्री उपलब्ध नहीं';

  @override
  String get resultNotOnLabel => 'लेबल पर नहीं';

  @override
  String get resultNutritionTitle => 'प्रति 100 ग्राम/मि.ली. पोषण';

  @override
  String resultProductPhoto(String name) {
    return '$name की फ़ोटो';
  }

  @override
  String get resultScanAnother => 'दूसरा उत्पाद स्कैन करें';

  @override
  String resultSuitsJump(String name, String status) {
    return '$name: $status। नतीजे पर जाएँ';
  }

  @override
  String get resultTitle => 'परिणाम';

  @override
  String get resultWhoItSuits => 'किसके लिए कैसा है';

  @override
  String get resultYou => 'आप';

  @override
  String get scanCameraDenied =>
      'कैमरा की अनुमति बंद है। आप बारकोड टाइप कर सकते हैं।';

  @override
  String get scanCameraUnavailable =>
      'कैमरा नहीं मिला। आप बारकोड टाइप कर सकते हैं।';

  @override
  String get scanHoldSteady => 'फ़ोन स्थिर रखें';

  @override
  String get scanInvalid =>
      'बारकोड के नीचे लिखे 8, 12, 13 या 14 अंक दर्ज करें।';

  @override
  String get scanLabelHint => 'बारकोड नहीं है? इसके बजाय लेबल की फ़ोटो लें।';

  @override
  String get scanManualEntry => 'या बारकोड टाइप करें';

  @override
  String get scanManualPlaceholder => 'जैसे 8901063201089';

  @override
  String get scanNotFound => 'यह उत्पाद अभी हमें नहीं मिला।';

  @override
  String get scanOffUnavailable =>
      'उत्पाद डेटाबेस अभी व्यस्त है। कृपया थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get scanRetry => 'फिर से कोशिश करें';

  @override
  String get scanScanning => 'कैमरा बारकोड की ओर रखें';

  @override
  String get scanSubmit => 'यह उत्पाद जाँचें';

  @override
  String get scanSubtitle =>
      'कैमरे को बारकोड की ओर रखें, या नीचे नंबर टाइप करें।';

  @override
  String get scanTitle => 'बारकोड स्कैन करें';

  @override
  String get scanTorchOff => 'टॉर्च बंद करें';

  @override
  String get scanTorchOn => 'टॉर्च चालू करें';

  @override
  String get searchHint =>
      'नाम या ब्रांड से उत्पाद ढूँढें, फिर उसे खोलें या तुलना करें।';

  @override
  String get searchNoResults => 'कोई उत्पाद नहीं मिला।';

  @override
  String get searchOffDegraded => 'और परिणाम बाद में जोड़े जाएँगे।';

  @override
  String get searchPlaceholder => 'नाम या ब्रांड से खोजें';

  @override
  String get searchSortLabel => 'क्रम';

  @override
  String get searchSortRelevance => 'सबसे मिलते-जुलते';

  @override
  String get searchSourceOff => 'Open Food Facts';

  @override
  String get searchSourceOurs => 'SmartNutri';

  @override
  String get searchTitle => 'उत्पाद खोजें';

  @override
  String get searchTooShort => 'कम से कम 3 अक्षर लिखें।';

  @override
  String get settingsAboutTitle => 'SmartNutri के बारे में';

  @override
  String get settingsAccountTitle => 'खाता';

  @override
  String get settingsDeleteBody =>
      'इससे आपका खाता, आपके परिवार की प्रोफ़ाइलें और स्वास्थ्य डेटा, स्कैन, खाने की एंट्री और लेबल की फ़ोटो हमेशा के लिए हट जाएँगे। आपके जोड़े गए उत्पाद आपके नाम के बिना साझा सूची में रहेंगे। इसे वापस नहीं किया जा सकता।';

  @override
  String get settingsDeleteButton => 'खाता हटाएँ';

  @override
  String get settingsDeleteConfirm => 'हमेशा के लिए हटाएँ';

  @override
  String settingsDeleteConfirmLabel(String word) {
    return 'पुष्टि के लिए $word लिखें';
  }

  @override
  String get settingsDeleteConfirmWord => 'DELETE';

  @override
  String get settingsDeleteDialogTitle => 'अपना खाता हमेशा के लिए हटाएँ?';

  @override
  String get settingsDeleteRetrying =>
      'अभी भी हटाया जा रहा है। फिर से कोशिश कर रहे हैं…';

  @override
  String get settingsDeleteTitle => 'खाता हटाएँ';

  @override
  String get settingsDeleting => 'आपका खाता हटाया जा रहा है…';

  @override
  String get settingsDiaryBodyFat => 'शरीर में वसा %';

  @override
  String get settingsDiaryMeals => 'भोजन';

  @override
  String get settingsDiaryNumbersHideAll => 'सभी संख्याएँ छिपाएँ';

  @override
  String get settingsDiaryNumbersHideEnergy => 'कैलोरी छिपाएँ';

  @override
  String get settingsDiaryNumbersHideNote =>
      'आप फिर भी खाना दर्ज कर सकते हैं। आपकी गाइड पृष्ठभूमि में काम करती रहती है।';

  @override
  String get settingsDiaryNumbersShow => 'संख्याएँ दिखाएँ';

  @override
  String get settingsDiaryNumbersTitle => 'संख्याएँ';

  @override
  String get settingsDiaryReset => 'दैनिक गाइड रीसेट करें';

  @override
  String get settingsDiaryResetConfirm =>
      'अपनी दैनिक गाइड रीसेट करें? आपका फ़ूड लॉग बना रहेगा।';

  @override
  String get settingsDiaryTitle => 'डायरी और दैनिक गाइड';

  @override
  String get settingsLanguageBody => 'इस डिवाइस पर SmartNutri की भाषा चुनें।';

  @override
  String get settingsLanguageSystem => 'डिवाइस की भाषा';

  @override
  String get shareButton => 'शेयर करें';

  @override
  String get shareCopied => 'लिंक कॉपी हो गया';

  @override
  String get shareCopyLink => 'लिंक कॉपी करें';

  @override
  String get shareInclude => 'किसी व्यक्ति का नतीजा जोड़ें (वैकल्पिक)';

  @override
  String shareLink(String url) {
    return 'SmartNutri से जाँचा गया: $url';
  }

  @override
  String get sharePreview => 'संदेश का पूर्वावलोकन';

  @override
  String get sharePrivacyNote =>
      'केवल उत्पाद और उसका ग्रेड शेयर होता है, और जिन लोगों को आप चुनें उनका नतीजा। स्वास्थ्य की जानकारी निजी रहती है।';

  @override
  String get shareRelationChild => 'बच्चा';

  @override
  String get shareRelationOther => 'परिवार का सदस्य';

  @override
  String get shareRelationParent => 'माता/पिता';

  @override
  String get shareRelationSelf => 'मैं';

  @override
  String get shareRelationSpouse => 'जीवनसाथी';

  @override
  String shareResultMember(String status, String who) {
    return '$who: $status';
  }

  @override
  String shareResultProductOnly(String grade, String product) {
    return '$product — न्यूट्री-स्कोर $grade (गणना SmartNutri ने की है)।';
  }

  @override
  String shareResultProductOnlyUngraded(String product) {
    return '$product — न्यूट्री-स्कोर के लिए लेबल पर पर्याप्त जानकारी नहीं।';
  }

  @override
  String shareResultText(String grade, String members, String product) {
    return '$product — न्यूट्री-स्कोर $grade (गणना SmartNutri ने की है)। $members।';
  }

  @override
  String shareResultUngraded(String members, String product) {
    return '$product — न्यूट्री-स्कोर के लिए लेबल पर पर्याप्त जानकारी नहीं। $members।';
  }

  @override
  String shareWeekly(String logged, String scans) {
    return 'SmartNutri पर हमारा हफ़्ता — जाँचे गए उत्पाद: $scans, दर्ज की गई चीज़ें: $logged।';
  }

  @override
  String get shareWeeklyButton => 'हमारा हफ़्ता शेयर करें';

  @override
  String get shareWhatsapp => 'WhatsApp पर शेयर करें';

  @override
  String get statusAvoid => 'बचें';

  @override
  String get statusCaution => 'सावधानी';

  @override
  String get statusOk => 'ठीक है';

  @override
  String get statusUnknown => 'लेबल स्पष्ट नहीं';

  @override
  String get summaryBandNear => 'सीमा के करीब';

  @override
  String get summaryBandOk => 'सीमा के भीतर';

  @override
  String get summaryBandOver => 'सीमा से ज़्यादा';

  @override
  String get summaryBandUnknown => 'पर्याप्त जानकारी नहीं';

  @override
  String get summaryIncomplete =>
      'कुछ दर्ज चीज़ों के लेबल पर यह मान नहीं है, इसलिए असली कुल इससे ज़्यादा हो सकता है।';

  @override
  String get summaryKcalInfo =>
      'कैलोरी केवल जानकारी के लिए दिखाई गई है। अभी कोई निजी कैलोरी लक्ष्य नहीं है।';

  @override
  String summaryKcalTotal(String total) {
    return '$total kcal';
  }

  @override
  String get summaryLimitsNote => 'सीमाएँ अभी चिकित्सक की समीक्षा में हैं।';

  @override
  String get summaryNoProteinTarget =>
      'इस सदस्य के लिए प्रोटीन का कोई लक्ष्य नहीं है';

  @override
  String get summaryNothingLogged => 'इस दिन कुछ दर्ज नहीं किया गया।';

  @override
  String get summaryNutrientEnergyKcal => 'कैलोरी';

  @override
  String get summaryNutrientProteinG => 'प्रोटीन';

  @override
  String get summaryNutrientSaltG => 'नमक';

  @override
  String get summaryNutrientSugarsG => 'शर्करा';

  @override
  String summaryProteinOfTarget(String target, String total) {
    return '$target ग्राम के लक्ष्य में से $total ग्राम';
  }

  @override
  String get summarySugarNote =>
      'लेबल पर कुल शर्करा होती है, जिसमें प्राकृतिक शर्करा भी शामिल है, इसलिए यह कुल केवल अतिरिक्त चीनी से ज़्यादा हो सकता है।';

  @override
  String get summaryTitleDay => 'आज';

  @override
  String get summaryTitleWeek => 'पिछले 7 दिन';

  @override
  String summaryTotalG(String total) {
    return '$total ग्राम';
  }

  @override
  String summaryTotalOfLimit(String limit, String total) {
    return '$limit ग्राम में से $total ग्राम';
  }

  @override
  String get summaryWeekNote =>
      'हफ़्ते की तुलना हर उस दिन की दैनिक सीमा से की जाती है, जिस दिन कुछ दर्ज किया गया।';

  @override
  String get targetsActivityLight => 'हल्का सक्रिय';

  @override
  String get targetsActivityLightHint =>
      'दिन में कुछ समय खड़े रहना, या हफ़्ते में 1 से 3 दिन हल्की कसरत';

  @override
  String get targetsActivityModerate => 'सक्रिय';

  @override
  String get targetsActivityModerateHint =>
      'सक्रिय काम, या हफ़्ते में 3 से 5 दिन कसरत';

  @override
  String get targetsActivitySedentary => 'ज़्यादातर बैठे रहना';

  @override
  String get targetsActivitySedentaryHint => 'डेस्क का काम और कम चलना';

  @override
  String get targetsActivityVery => 'बहुत सक्रिय';

  @override
  String get targetsActivityVeryHint =>
      'कठिन शारीरिक काम, या हफ़्ते में 6 से 7 दिन कठिन प्रशिक्षण';

  @override
  String get targetsBodyFatHint =>
      'अगर आपको पता है, जैसे बॉडी-कंपोज़िशन स्केल से, तो हम आपकी प्रोटीन गाइड लीन मास पर आधारित करते हैं। खाली छोड़ने पर हम आपका वज़न इस्तेमाल करते हैं।';

  @override
  String get targetsBodyFatLabel => 'शरीर में वसा % (वैकल्पिक)';

  @override
  String targetsBodyFatOutOfRange(String max, String min) {
    return 'कृपया $min से $max के बीच की संख्या दर्ज करें।';
  }

  @override
  String get targetsCarbs => 'कार्ब्स';

  @override
  String get targetsDirectionGain => 'धीरे-धीरे वज़न बढ़ाएँ';

  @override
  String get targetsDirectionLose => 'धीरे-धीरे वज़न घटाएँ';

  @override
  String get targetsDirectionMaintain => 'वज़न वही रखें';

  @override
  String get targetsEnergy => 'कैलोरी';

  @override
  String get targetsFat => 'वसा';

  @override
  String get targetsFieldActivity => 'गतिविधि स्तर';

  @override
  String get targetsFieldBirthYear => 'जन्म वर्ष';

  @override
  String get targetsFieldBodyFat => 'शरीर में वसा';

  @override
  String get targetsFieldHeight => 'ऊँचाई';

  @override
  String get targetsFieldSex => 'लिंग';

  @override
  String get targetsFieldWeight => 'वज़न';

  @override
  String get targetsFlagAverageSexReference =>
      'यह गाइड दोनों के बीच का अनुमान इस्तेमाल करती है।';

  @override
  String get targetsFlagCarbsBelowReference =>
      'कार्ब्स सामान्य न्यूनतम 130 ग्राम प्रतिदिन से कम हैं। आहार विशेषज्ञ आपको इसे ठीक करने में मदद कर सकते हैं।';

  @override
  String get targetsFlagCarbsBelowReferenceHidden =>
      'कार्ब्स सामान्य न्यूनतम मात्रा से कम हैं। आहार विशेषज्ञ आपको इसे समायोजित करने में मदद कर सकते हैं।';

  @override
  String get targetsFlagDeficitCapped => 'हमने रोज़ का बदलाव हल्का रखा है।';

  @override
  String targetsFlagFloorApplied(String value) {
    return 'हम $value किलोकैलोरी प्रतिदिन से कम का सुझाव नहीं देते। डॉक्टर या आहार विशेषज्ञ आपको सलाह दे सकते हैं।';
  }

  @override
  String get targetsFlagFloorAppliedHidden =>
      'हम इससे कम का सुझाव नहीं देते। डॉक्टर या आहार विशेषज्ञ आपको सलाह दे सकते हैं।';

  @override
  String get targetsFlagFloorLimitsDeficit =>
      'आपकी चुनी हुई गति सुरक्षित न्यूनतम सीमा में संभव नहीं है, इसलिए यह गाइड वज़न वही रखने के लिए है।';

  @override
  String get targetsFlagGoalWeightReached =>
      'आप अपने लक्ष्य वज़न पर हैं। अब गाइड वज़न वही रखने के लिए है।';

  @override
  String get targetsFlagOutsideEquationAgeRange =>
      'आपकी उम्र में यह अनुमान कम पक्का है।';

  @override
  String get targetsFlagProteinCapped =>
      'हमने प्रोटीन को आपकी कैलोरी का मध्यम हिस्सा रखा है।';

  @override
  String get targetsFlagRateCapped =>
      'हमने गति को उपलब्ध सबसे नज़दीकी विकल्प पर रखा है।';

  @override
  String get targetsFlagTaperActive =>
      'आप अपने लक्ष्य के करीब हैं, इसलिए गति धीमी हो रही है।';

  @override
  String get targetsFlagUnderweightMaintenance =>
      'इसके बजाय हम आपको स्थिर वज़न बनाए रखने में मदद कर सकते हैं।';

  @override
  String targetsGValue(String value) {
    return '$value ग्राम';
  }

  @override
  String targetsHowActivity(String value) {
    return 'गतिविधि गुणक: $value';
  }

  @override
  String targetsHowAdjustment(String value) {
    return 'आपके लक्ष्य के लिए बदलाव: $value किलोकैलोरी प्रतिदिन';
  }

  @override
  String targetsHowBmr(String value) {
    return 'आराम में अनुमानित ऊर्जा: $value किलोकैलोरी';
  }

  @override
  String targetsHowFloor(String value) {
    return 'हम इससे कम का सुझाव नहीं देते: $value किलोकैलोरी प्रतिदिन';
  }

  @override
  String targetsHowMaintenance(String value) {
    return 'वज़न स्थिर रखने के लिए अनुमानित ऊर्जा: $value किलोकैलोरी';
  }

  @override
  String targetsHowProtein(String per_kg, String weight) {
    return 'प्रोटीन: आपके वज़न ($weight किग्रा) के प्रति किग्रा $per_kg ग्राम';
  }

  @override
  String targetsHowProteinAdjusted(String per_kg, String weight) {
    return 'प्रोटीन: समायोजित वज़न ($weight किग्रा) के प्रति किग्रा $per_kg ग्राम';
  }

  @override
  String targetsHowProteinLean(String per_kg, String weight) {
    return 'प्रोटीन: लीन मास ($weight किग्रा) के प्रति किग्रा $per_kg ग्राम';
  }

  @override
  String get targetsHowSources => 'स्रोत और तरीका';

  @override
  String get targetsHowTitle => 'हमने यह कैसे निकाला';

  @override
  String targetsHowWeightLatest(String value) {
    return 'इस्तेमाल किया गया वज़न: $value किग्रा (आपका ताज़ा वज़न)';
  }

  @override
  String targetsHowWeightTrend(String value) {
    return 'इस्तेमाल किया गया वज़न: $value किग्रा (आपका रुझान)';
  }

  @override
  String get targetsIntroBody =>
      'आपकी जानकारी पर आधारित एक अनुमान, जो आपका मार्गदर्शन करे। यह जानकारी है, चिकित्सा सलाह नहीं।';

  @override
  String get targetsIntroTitle => 'आपकी दैनिक गाइड';

  @override
  String targetsKcalValue(String value) {
    return '$value किलोकैलोरी';
  }

  @override
  String get targetsMinor =>
      'दैनिक गाइड वयस्कों के लिए हैं। आप फिर भी खाना दर्ज कर सकते हैं।';

  @override
  String targetsNeedsBodyData(String fields) {
    return 'दैनिक गाइड देखने के लिए $fields जोड़ें।';
  }

  @override
  String get targetsPendingReview => 'चिकित्सक की समीक्षा लंबित';

  @override
  String get targetsPregnancyNo => 'नहीं';

  @override
  String get targetsPregnancyPaused =>
      'गर्भावस्था और स्तनपान के दौरान दैनिक गाइड रुकी रहती है। अपनी ज़रूरतों के बारे में कृपया डॉक्टर से पूछें। आप फिर भी खाना दर्ज कर सकती हैं।';

  @override
  String get targetsPregnancyPreferNot => 'बताना नहीं चाहते';

  @override
  String get targetsPregnancyQuestion =>
      'क्या आप गर्भवती हैं या स्तनपान करा रही हैं?';

  @override
  String get targetsPregnancyYes => 'हाँ';

  @override
  String get targetsProtein => 'प्रोटीन';

  @override
  String targetsRateOption(String kg, String pct) {
    return 'लगभग $kg किग्रा प्रति सप्ताह (शरीर के वज़न का $pct%)';
  }

  @override
  String targetsRateOptionPct(String pct) {
    return 'हर हफ़्ते शरीर के वज़न का लगभग $pct%';
  }

  @override
  String get targetsRateTitle => 'गति';

  @override
  String get targetsSave => 'मेरी दैनिक गाइड सहेजें';

  @override
  String get targetsSetupCta => 'अपनी दैनिक गाइड सेट करें';

  @override
  String get targetsSexReferenceAverage => 'दोनों के बीच का';

  @override
  String get targetsSexReferenceFemale => 'महिला का अनुमान';

  @override
  String get targetsSexReferenceMale => 'पुरुष का अनुमान';

  @override
  String get targetsSexReferenceTitle =>
      'हमें कौन सा अनुमान इस्तेमाल करना चाहिए?';

  @override
  String get targetsSkip => 'छोड़ें, बस खाना दर्ज करें';

  @override
  String get targetsStepAbout => 'आपके बारे में';

  @override
  String get targetsStepActivity => 'गतिविधि';

  @override
  String get targetsStepGoal => 'आपका लक्ष्य';

  @override
  String get targetsStepGuide => 'आपकी गाइड';

  @override
  String get targetsTargetWeight => 'लक्ष्य वज़न (वैकल्पिक)';

  @override
  String targetsTargetWeightTooLow(String min) {
    return 'कृपया $min किग्रा या उससे ज़्यादा चुनें।';
  }

  @override
  String get targetsTitle => 'आपकी दैनिक गाइड';

  @override
  String get targetsUnderweight =>
      'इसके बजाय हम आपको स्थिर वज़न बनाए रखने में मदद कर सकते हैं।';

  @override
  String targetsUnusualConfirm(String fields) {
    return 'कृपया $fields जाँचें। क्या यह सही है?';
  }

  @override
  String unitAmountHintMl(String amount, String unit) {
    return '1 $unit ≈ $amount मिली';
  }

  @override
  String unitCup(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कप',
      one: 'कप',
    );
    return '$_temp0';
  }

  @override
  String get unitEditGrams => 'इस माप के ग्राम बदलें';

  @override
  String unitG(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ग्राम',
      one: 'ग्राम',
    );
    return '$_temp0';
  }

  @override
  String unitGlass(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'गिलास',
      one: 'गिलास',
    );
    return '$_temp0';
  }

  @override
  String unitGramsHint(String grams, String unit) {
    return '1 $unit ≈ $grams ग्राम';
  }

  @override
  String unitKatori(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कटोरियाँ',
      one: 'कटोरी',
    );
    return '$_temp0';
  }

  @override
  String unitKatoriLarge(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बड़ी कटोरियाँ',
      one: 'बड़ी कटोरी',
    );
    return '$_temp0';
  }

  @override
  String unitKatoriMedium(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'मध्यम कटोरियाँ',
      one: 'मध्यम कटोरी',
    );
    return '$_temp0';
  }

  @override
  String unitKatoriSmall(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'छोटी कटोरियाँ',
      one: 'छोटी कटोरी',
    );
    return '$_temp0';
  }

  @override
  String unitMl(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'मिली',
      one: 'मिली',
    );
    return '$_temp0';
  }

  @override
  String unitMlHint(String ml) {
    return '$ml मिली';
  }

  @override
  String unitPiece(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'पीस',
      one: 'पीस',
    );
    return '$_temp0';
  }

  @override
  String unitPieceLarge(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बड़े पीस',
      one: 'बड़ा पीस',
    );
    return '$_temp0';
  }

  @override
  String unitPieceMedium(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'मध्यम पीस',
      one: 'मध्यम पीस',
    );
    return '$_temp0';
  }

  @override
  String unitPieceSmall(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'छोटे पीस',
      one: 'छोटा पीस',
    );
    return '$_temp0';
  }

  @override
  String get unitResetGrams => 'मानक मान इस्तेमाल करें';

  @override
  String unitRoti(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'रोटियाँ',
      one: 'रोटी',
    );
    return '$_temp0';
  }

  @override
  String unitServing(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सर्विंग',
      one: 'सर्विंग',
    );
    return '$_temp0';
  }

  @override
  String unitSetGrams(String unit) {
    return '$unit के ग्राम सेट करें';
  }

  @override
  String unitSlice(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'स्लाइस',
      one: 'स्लाइस',
    );
    return '$_temp0';
  }

  @override
  String unitTbsp(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'बड़े चम्मच',
      one: 'बड़ा चम्मच',
    );
    return '$_temp0';
  }

  @override
  String unitTsp(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'छोटे चम्मच',
      one: 'छोटा चम्मच',
    );
    return '$_temp0';
  }

  @override
  String get unitUnknown =>
      'इस माप के ग्राम हमें अभी पता नहीं हैं। ग्राम में मात्रा डालें या अपना मान सेट करें।';

  @override
  String get unitYourValue => 'आपका मान';

  @override
  String get userTypesChangeLater => 'आप इसे प्रोफ़ाइल में बदल सकते हैं';

  @override
  String get userTypesConsentNeeded =>
      'स्वास्थ्य जानकारी सहेजने के लिए स्वास्थ्य डेटा पर आपकी सहमति ज़रूरी है।';

  @override
  String get userTypesConsentNote =>
      'इनमें से कुछ चुनने पर आपकी प्रोफ़ाइल में जानकारी जोड़ने का सुझाव आ सकता है। यह तभी सहेजा जाएगा जब आप पुष्टि करेंगे, और स्वास्थ्य डेटा के लिए आपकी सहमति होने पर ही।';

  @override
  String get userTypesContinue => 'आगे बढ़ें';

  @override
  String get userTypesEdit => 'अपनी पसंद बदलें';

  @override
  String get userTypesFollowUpAllergyDietAllergensQuestion =>
      'हम किन एलर्जी के लिए जाँच करें?';

  @override
  String get userTypesFollowUpAllergyDietDietQuestion =>
      'आप कौन सी डाइट अपनाते हैं?';

  @override
  String get userTypesFollowUpEatBetterHint =>
      'जैसे पाम ऑयल या कृत्रिम मिठास। आप इन्हें अभी या बाद में जोड़ सकते हैं।';

  @override
  String get userTypesFollowUpEatBetterQuestion => 'ऐसी सामग्री जिसे हम बताएँ';

  @override
  String get userTypesFollowUpFamilyChildren => 'बच्चे';

  @override
  String get userTypesFollowUpFamilyOthers => 'अन्य';

  @override
  String get userTypesFollowUpFamilyParents => 'माता-पिता';

  @override
  String get userTypesFollowUpFamilyPartner => 'जीवनसाथी';

  @override
  String get userTypesFollowUpFamilyQuestion =>
      'आप किसके लिए खाना जाँच रहे हैं?';

  @override
  String get userTypesFollowUpGymBuildMuscle => 'मांसपेशियाँ बनाना';

  @override
  String get userTypesFollowUpGymLoseFat => 'चर्बी घटाना';

  @override
  String get userTypesFollowUpGymQuestion => 'आपका मुख्य लक्ष्य क्या है?';

  @override
  String get userTypesFollowUpGymStayFit => 'फ़िट रहना';

  @override
  String get userTypesFollowUpHealthConditionQuestion =>
      'इनमें से कौन सा लागू होता है?';

  @override
  String get userTypesMaxReached => 'आप अधिकतम 3 चुन सकते हैं।';

  @override
  String get userTypesNotCoveredBody =>
      'थायरॉइड, कोलेस्ट्रॉल, किडनी रोग और गर्भावस्था अभी शामिल नहीं हैं, इसलिए नतीजों में इनका ध्यान नहीं रखा जाता।';

  @override
  String get userTypesNotCoveredTitle => 'अभी शामिल नहीं';

  @override
  String get userTypesPickUpTo => 'अधिकतम 3 चुनें';

  @override
  String get userTypesPrefillApply => 'प्रोफ़ाइल में जोड़ें';

  @override
  String get userTypesPrefillBody =>
      'आपकी पुष्टि के बिना कुछ नहीं जोड़ा जाता। यह जानकारी है, चिकित्सकीय सलाह नहीं।';

  @override
  String get userTypesPrefillGoalConflict =>
      'आपने वज़न घटाना और जिम दोनों चुने हैं। प्रोफ़ाइल के लिए एक लक्ष्य चुनें।';

  @override
  String get userTypesPrefillGoalNeither =>
      'कोई नहीं (मेरा मौजूदा लक्ष्य रखें)';

  @override
  String userTypesPrefillLineAllergens(String values) {
    return 'एलर्जी: $values';
  }

  @override
  String userTypesPrefillLineConditions(String values) {
    return 'स्वास्थ्य स्थितियाँ: $values';
  }

  @override
  String userTypesPrefillLineCustomAlerts(String values) {
    return 'सामग्री अलर्ट: $values';
  }

  @override
  String userTypesPrefillLineDiet(String value) {
    return 'डाइट: $value';
  }

  @override
  String userTypesPrefillLineGoal(String value) {
    return 'लक्ष्य: $value';
  }

  @override
  String get userTypesPrefillNotNow => 'अभी नहीं';

  @override
  String get userTypesPrefillNothing => 'जोड़ने के लिए कुछ नहीं।';

  @override
  String get userTypesPrefillTitle => 'क्या इन्हें आपकी प्रोफ़ाइल में जोड़ें?';

  @override
  String get userTypesSaved => 'सहेजा गया';

  @override
  String get userTypesSkip => 'अभी छोड़ें';

  @override
  String get userTypesSubtitle =>
      'हम ऐप को आपकी ज़रूरत के हिसाब से सजाते हैं। स्कैन और नतीजे वैसे ही रहते हैं।';

  @override
  String get userTypesTileAllergyDietSubtitle =>
      'एलर्जन, शाकाहारी, वीगन या जैन के लिए लेबल जाँचें';

  @override
  String get userTypesTileAllergyDietTitle => 'खाने की एलर्जी या खास डाइट';

  @override
  String get userTypesTileEatBetterSubtitle =>
      'उत्पादनों की तुलना करें और लेबल समझें';

  @override
  String get userTypesTileEatBetterTitle => 'बस बेहतर खाना';

  @override
  String get userTypesTileFamilySubtitle =>
      'बच्चों, माता-पिता या घर में सबके लिए खाना जाँचें';

  @override
  String get userTypesTileFamilyTitle => 'मेरा परिवार';

  @override
  String get userTypesTileGymSubtitle =>
      'प्रोटीन ट्रैक करें और प्रोटीन उत्पादों की तुलना करें';

  @override
  String get userTypesTileGymTitle => 'जिम और फ़िटनेस';

  @override
  String get userTypesTileHealthConditionSubtitle =>
      'डायबिटीज़, प्री-डायबिटीज़, PCOS या हाई ब्लड प्रेशर';

  @override
  String get userTypesTileHealthConditionTitle => 'कोई स्वास्थ्य स्थिति';

  @override
  String get userTypesTileWeightLossSubtitle =>
      'जो खाते हैं उसमें चीनी, नमक, कैलोरी और प्रोटीन देखें';

  @override
  String get userTypesTileWeightLossTitle => 'वज़न घटाना';

  @override
  String get userTypesTitle => 'आप SmartNutri पर किस लिए आए हैं?';

  @override
  String verdictConfidenceNote(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'low_confidence': 'लेबल पढ़ना कठिन था, इसलिए यह परिणाम कम निश्चित है।',
      'other': 'कुछ डेटा अनिश्चित है।',
    });
    return '$_temp0';
  }

  @override
  String verdictForMember(String name, String status) {
    return '$name के लिए $status';
  }

  @override
  String verdictForYou(String status) {
    return 'आपके लिए $status';
  }

  @override
  String get verdictHideReasons => 'कारण छिपाएँ';

  @override
  String get verdictProfileNotSetUp =>
      'प्रोफ़ाइल सेट नहीं है: उम्र, एलर्जी और आहार की अभी जाँच नहीं हुई है।';

  @override
  String get verdictReasonUnavailable =>
      'इस नतीजे की जानकारी इस संस्करण में उपलब्ध नहीं है।';

  @override
  String verdictRuleApplied(String rule) {
    return 'लागू नियम: $rule';
  }

  @override
  String get verdictShowAllReasons => 'सभी कारण दिखाएँ';

  @override
  String get verdictSpokenAvoid => 'इस सदस्य के लिए, इस उत्पाद से बचें।';

  @override
  String get verdictSpokenCaution =>
      'इस सदस्य के लिए, इस उत्पाद के साथ सावधानी रखें।';

  @override
  String get verdictSpokenOk => 'इस सदस्य के लिए यह उत्पाद ठीक लगता है।';

  @override
  String get verdictSpokenUnknown =>
      'इस सदस्य के लिए लेबल स्पष्ट नहीं है, इसलिए हम कुछ नहीं कह सकते।';

  @override
  String get verdictStatusAvoid => 'बचें';

  @override
  String get verdictStatusCaution => 'सावधानी';

  @override
  String get verdictStatusOk => 'ठीक है';

  @override
  String get verdictStatusUnknown => 'लेबल स्पष्ट नहीं';

  @override
  String get voiceAiUnavailable =>
      'आवाज़ वाले जवाब अभी उपलब्ध नहीं हैं। कृपया बाद में फिर कोशिश करें।';

  @override
  String get voiceAnswerTitle => 'जवाब';

  @override
  String get voiceButtonHold => 'पूछने के लिए दबाकर रखें';

  @override
  String voiceButtonHoldFor(String name) {
    return 'पूछने के लिए दबाकर रखें, $name';
  }

  @override
  String get voiceButtonTapStart => 'पूछना शुरू करने के लिए छुएँ';

  @override
  String get voiceButtonTapStop => 'रोकने और भेजने के लिए छुएँ';

  @override
  String voiceElapsed(String seconds) {
    return '30 में से $seconds सेकंड';
  }

  @override
  String get voiceHint =>
      'बटन दबाकर रखें, इस उत्पाद के बारे में पूछें, फिर छोड़ दें। शुरू करने के लिए Space दबाएँ और भेजने के लिए फिर से दबाएँ।';

  @override
  String get voiceMicDenied =>
      'माइक्रोफ़ोन की अनुमति बंद है। आवाज़ से पूछने के लिए सेटिंग्स में इसे चालू करें।';

  @override
  String get voiceNoMic => 'इस डिवाइस पर माइक्रोफ़ोन नहीं मिला।';

  @override
  String get voiceNotUnderstood =>
      'हमें कोई सवाल सुनाई नहीं दिया। बटन दबाए रखें और साफ़ बोलें।';

  @override
  String get voicePlaying => 'जवाब सुनाया जा रहा है';

  @override
  String get voiceRateLimited =>
      'आज के आवाज़ वाले सवालों की सीमा पूरी हो गई है।';

  @override
  String get voiceRecording => 'सुन रहे हैं… भेजने के लिए छोड़ें';

  @override
  String get voiceReplay => 'फिर से सुनें';

  @override
  String get voiceThinking => 'आपका जवाब तैयार हो रहा है…';

  @override
  String get voiceTitle => 'सवाल पूछें';

  @override
  String get voiceTooLong => 'कृपया अपना सवाल 30 सेकंड से छोटा रखें।';

  @override
  String get voiceUnsupportedBrowser =>
      'इस ब्राउज़र में आवाज़ से सवाल नहीं पूछे जा सकते। Chrome, Edge या Firefox का नया संस्करण आज़माएँ।';

  @override
  String get voiceWordSafe => 'सुरक्षित';

  @override
  String voiceYouAsked(String question) {
    return 'आपने पूछा: $question';
  }

  @override
  String get warningBasisMismatch =>
      'हम समझ नहीं पाए कि ये मान प्रति 100 g हैं या प्रति सर्विंग। पैक पर जो दिखे, वह चुनें।';

  @override
  String get warningCategoryCheck =>
      'जाँचें कि उत्पाद का प्रकार सही है, क्योंकि इससे मानों को पढ़ने का तरीका बदलता है।';

  @override
  String get warningCategoryUnknown =>
      'हम समझ नहीं पाए कि यह किस तरह का उत्पाद है। एक चुनें।';

  @override
  String get warningColumnMismatch =>
      'इस पोषक तत्व के प्रति 100 ग्राम और प्रति सर्विंग मान सर्विंग साइज़ से मेल नहीं खा रहे। दोनों पैक पर जाँचें।';

  @override
  String get warningDecimalShift =>
      'इस मान में दशमलव बिंदु शायद गलत पढ़ा गया है। इसे पैक पर जाँचें।';

  @override
  String get warningDerivedFromServing =>
      'यह मान प्रति सर्विंग की मात्रा से निकाला गया है। इसे पैक से मिलाकर देखें।';

  @override
  String get warningEnergyMismatch =>
      'ऊर्जा का मान बाकी मानों से मेल नहीं खा रहा। इसे पैक पर जाँचें।';

  @override
  String get warningFatPartsMismatch =>
      'संतृप्त और ट्रांस वसा मिलाकर कुल वसा से ज़्यादा हो रहे हैं। ये मान पैक पर जाँचें।';

  @override
  String get warningImplausibleValue =>
      'यह मान असामान्य लग रहा है। कृपया इसे पैक से मिलाकर देखें।';

  @override
  String get warningKcalKjMismatch =>
      'kcal और kJ के मान आपस में मेल नहीं खा रहे। दोनों पैक पर जाँचें।';

  @override
  String get warningLowConfidence =>
      'लेबल पढ़ना मुश्किल था। कृपया हर मान को पैक से मिलाकर जाँचें।';

  @override
  String get warningPer100gMissing =>
      'पैक पर प्रति 100 g के मान नहीं मिले। संख्याएँ जाँचें या पैक से भरें।';

  @override
  String get warningPerServingIgnored =>
      'पैक के प्रति सर्विंग वाले मान इस्तेमाल नहीं किए गए। जाँचें कि प्रति 100 g के मान सही हैं।';

  @override
  String get warningSaltSodiumMismatch =>
      'नमक और सोडियम के मान आपस में मेल नहीं खा रहे। दोनों पैक पर जाँचें।';

  @override
  String get warningSodiumUnitSuspect =>
      'इस उत्पाद के लिए सोडियम बहुत कम लग रहा है। पैक पर देखें कि यह mg में छपा है या g में, और वही इकाई चुनें।';

  @override
  String get warningUnitUnconfirmed =>
      'इस मान की इकाई साफ़ नहीं थी। जैसा छपा है, वैसा mg या g चुनें।';

  @override
  String get warningUnreadableField =>
      'हम यह मान पढ़ नहीं पाए। इसे पैक से भरें या खाली छोड़ें।';

  @override
  String get warningUpperBound =>
      'पैक पर लिखा है कि इतनी मात्रा से \"कम\"। अगर यह सही है तो पुष्टि करें।';

  @override
  String get weightAdd => 'वज़न दर्ज करें';

  @override
  String get weightCheckEntry => 'इस वज़न को जाँच लें';

  @override
  String weightConfirmUnusual(String previous) {
    return 'यह आपके पिछले वज़न ($previous किग्रा) से काफ़ी अलग है। फिर भी सहेजें?';
  }

  @override
  String get weightConfirmUnusualHidden =>
      'यह आपके पिछले वज़न से काफ़ी अलग है। फिर भी सहेजें?';

  @override
  String get weightConsent =>
      'वज़न का रिकॉर्ड रखने के लिए SmartNutri को अपनी सेहत की जानकारी इस्तेमाल करने दें।';

  @override
  String get weightDate => 'तारीख़';

  @override
  String get weightDelete => 'वज़न हटाएँ';

  @override
  String get weightDeleteAll => 'सभी वज़न हटाएँ';

  @override
  String get weightDeleteAllConfirm =>
      'अपने सभी वज़न हटाएँ? इसे वापस नहीं किया जा सकता। आपकी प्रोफ़ाइल का वज़न जैसा है वैसा ही रहेगा।';

  @override
  String get weightDeleteAllDone => 'सभी वज़न हटा दिए गए';

  @override
  String get weightDeleteConfirm => 'यह वज़न हटाएँ?';

  @override
  String get weightEdit => 'वज़न बदलें';

  @override
  String get weightEmpty => 'अभी तक कोई वज़न दर्ज नहीं';

  @override
  String weightKgValue(String value) {
    return '$value किग्रा';
  }

  @override
  String get weightNoProjectionMovingAway =>
      'अभी आपका रुझान आपके लक्ष्य की ओर नहीं जा रहा है।';

  @override
  String get weightNoProjectionNoTarget =>
      'अनुमान देखने के लिए लक्ष्य वज़न तय करें।';

  @override
  String get weightNoProjectionReached => 'आप अपने लक्ष्य वज़न पर हैं।';

  @override
  String get weightNoProjectionTooFar =>
      'इस गति से लक्ष्य एक साल से भी ज़्यादा दूर है।';

  @override
  String get weightNoProjectionTooFewWeighIns =>
      'अनुमान देखने के लिए कुछ हफ़्तों में कुछ और बार वज़न दर्ज करें।';

  @override
  String get weightOutlier => 'रुझान में शामिल नहीं';

  @override
  String weightProjection(String date, String target) {
    return 'इसी गति से आप लगभग $date तक $target किग्रा तक पहुँच जाएँगे।';
  }

  @override
  String get weightRange30 => '30 दिन';

  @override
  String get weightRange365 => '1 साल';

  @override
  String get weightRange90 => '90 दिन';

  @override
  String weightRapidLoss(String pct) {
    return 'आपका वज़न हफ़्ते में $pct% से ज़्यादा तेज़ी से घट रहा है। धीमी गति आमतौर पर निभाना आसान होता है।';
  }

  @override
  String get weightRapidLossHidden =>
      'आपका वज़न तेज़ी से घट रहा है। धीमी गति आमतौर पर निभाना आसान होता है।';

  @override
  String get weightSaveAnyway => 'फिर भी सहेजें';

  @override
  String get weightTipSameTime =>
      'दिन में हर बार एक ही समय पर, जैसे उठने के बाद।';

  @override
  String get weightTitle => 'वज़न';

  @override
  String get weightTrend => 'रुझान';

  @override
  String weightWeeklyRate(String kg, String pct) {
    return 'लगभग $kg किग्रा प्रति सप्ताह (शरीर के वज़न का $pct%)';
  }
}
