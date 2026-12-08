import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_mr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('mr'),
  ];

  /// No description provided for @alertAddedSugar.
  ///
  /// In en, this message translates to:
  /// **'added sugar'**
  String get alertAddedSugar;

  /// No description provided for @alertArtificialSweetener.
  ///
  /// In en, this message translates to:
  /// **'artificial sweeteners'**
  String get alertArtificialSweetener;

  /// No description provided for @alertMaida.
  ///
  /// In en, this message translates to:
  /// **'maida (refined wheat flour)'**
  String get alertMaida;

  /// No description provided for @alertMsg.
  ///
  /// In en, this message translates to:
  /// **'MSG (monosodium glutamate)'**
  String get alertMsg;

  /// No description provided for @alertPalmOil.
  ///
  /// In en, this message translates to:
  /// **'palm oil'**
  String get alertPalmOil;

  /// No description provided for @allergenCrustacean.
  ///
  /// In en, this message translates to:
  /// **'Shellfish (crustaceans)'**
  String get allergenCrustacean;

  /// No description provided for @allergenEgg.
  ///
  /// In en, this message translates to:
  /// **'Egg'**
  String get allergenEgg;

  /// No description provided for @allergenFish.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get allergenFish;

  /// No description provided for @allergenGluten.
  ///
  /// In en, this message translates to:
  /// **'Gluten'**
  String get allergenGluten;

  /// No description provided for @allergenMilk.
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get allergenMilk;

  /// No description provided for @allergenMustard.
  ///
  /// In en, this message translates to:
  /// **'Mustard'**
  String get allergenMustard;

  /// No description provided for @allergenPeanut.
  ///
  /// In en, this message translates to:
  /// **'Peanut'**
  String get allergenPeanut;

  /// No description provided for @allergenSesame.
  ///
  /// In en, this message translates to:
  /// **'Sesame'**
  String get allergenSesame;

  /// No description provided for @allergenSoy.
  ///
  /// In en, this message translates to:
  /// **'Soy'**
  String get allergenSoy;

  /// No description provided for @allergenSulphite.
  ///
  /// In en, this message translates to:
  /// **'Sulphites'**
  String get allergenSulphite;

  /// No description provided for @allergenTreeNut.
  ///
  /// In en, this message translates to:
  /// **'Tree nuts'**
  String get allergenTreeNut;

  /// No description provided for @alternativesCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get alternativesCompare;

  /// No description provided for @alternativesForMember.
  ///
  /// In en, this message translates to:
  /// **'For {name}'**
  String alternativesForMember(String name);

  /// No description provided for @alternativesReasonNoBetterFound.
  ///
  /// In en, this message translates to:
  /// **'We did not find a product with a better Nutri-Score of this kind.'**
  String get alternativesReasonNoBetterFound;

  /// No description provided for @alternativesReasonNoCategory.
  ///
  /// In en, this message translates to:
  /// **'We cannot suggest options for this product yet.'**
  String get alternativesReasonNoCategory;

  /// No description provided for @alternativesReasonSourceProteinUnknown.
  ///
  /// In en, this message translates to:
  /// **'This product\'s label does not show enough protein and energy data to compare protein.'**
  String get alternativesReasonSourceProteinUnknown;

  /// No description provided for @alternativesReasonSourceSupplement.
  ///
  /// In en, this message translates to:
  /// **'We do not suggest other products for supplements.'**
  String get alternativesReasonSourceSupplement;

  /// No description provided for @alternativesReasonSourceUngraded.
  ///
  /// In en, this message translates to:
  /// **'This product does not have enough label data to compare.'**
  String get alternativesReasonSourceUngraded;

  /// No description provided for @alternativesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Same kind of product with a better Nutri-Score (calculated by SmartNutri)'**
  String get alternativesSubtitle;

  /// No description provided for @alternativesSugars.
  ///
  /// In en, this message translates to:
  /// **'Sugars: {value} g per 100 g/ml'**
  String alternativesSugars(String value);

  /// No description provided for @alternativesTitle.
  ///
  /// In en, this message translates to:
  /// **'Healthier options'**
  String get alternativesTitle;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'SmartNutri AI'**
  String get appName;

  /// No description provided for @attributionOff.
  ///
  /// In en, this message translates to:
  /// **'Data from Open Food Facts (ODbL)'**
  String get attributionOff;

  /// No description provided for @attributionSmartnutriRecipe.
  ///
  /// In en, this message translates to:
  /// **'Recipe by SmartNutri from USDA FoodData Central ingredients. Pending dietitian review.'**
  String get attributionSmartnutriRecipe;

  /// No description provided for @attributionUsdaFdc.
  ///
  /// In en, this message translates to:
  /// **'Nutrition data: USDA FoodData Central (public domain)'**
  String get attributionUsdaFdc;

  /// No description provided for @authChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get authChange;

  /// No description provided for @authCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get authCodeLabel;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Continue with email'**
  String get authEmail;

  /// No description provided for @authEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get authEmailLabel;

  /// No description provided for @authError.
  ///
  /// In en, this message translates to:
  /// **'Could not sign in. Please try again.'**
  String get authError;

  /// No description provided for @authGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get authGoogle;

  /// No description provided for @authOr.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get authOr;

  /// No description provided for @authPhone.
  ///
  /// In en, this message translates to:
  /// **'Continue with phone'**
  String get authPhone;

  /// No description provided for @authPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number (with country code)'**
  String get authPhoneLabel;

  /// No description provided for @authSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get authSendCode;

  /// No description provided for @authSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get authSignOut;

  /// No description provided for @authSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to check packaged foods for your family.'**
  String get authSubtitle;

  /// No description provided for @authTagline.
  ///
  /// In en, this message translates to:
  /// **'Know if a packaged food suits each person in your family.'**
  String get authTagline;

  /// No description provided for @authTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get authTitle;

  /// No description provided for @authVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get authVerify;

  /// No description provided for @categorySupplement.
  ///
  /// In en, this message translates to:
  /// **'Supplement'**
  String get categorySupplement;

  /// No description provided for @claimDiabeticFriendly.
  ///
  /// In en, this message translates to:
  /// **'Diabetic friendly'**
  String get claimDiabeticFriendly;

  /// No description provided for @claimHighProtein.
  ///
  /// In en, this message translates to:
  /// **'High protein'**
  String get claimHighProtein;

  /// No description provided for @claimLowFat.
  ///
  /// In en, this message translates to:
  /// **'Low fat'**
  String get claimLowFat;

  /// No description provided for @claimLowSodium.
  ///
  /// In en, this message translates to:
  /// **'Low sodium'**
  String get claimLowSodium;

  /// No description provided for @claimLowSugar.
  ///
  /// In en, this message translates to:
  /// **'Low sugar'**
  String get claimLowSugar;

  /// No description provided for @claimNoAddedSugar.
  ///
  /// In en, this message translates to:
  /// **'No added sugar'**
  String get claimNoAddedSugar;

  /// No description provided for @claimNoRefinedSugar.
  ///
  /// In en, this message translates to:
  /// **'No refined sugar'**
  String get claimNoRefinedSugar;

  /// No description provided for @claimProteinAmount.
  ///
  /// In en, this message translates to:
  /// **'Protein amount'**
  String get claimProteinAmount;

  /// No description provided for @claimReasonAddedSugarIngredient.
  ///
  /// In en, this message translates to:
  /// **'The ingredients include added sugar: {ingredients}.'**
  String claimReasonAddedSugarIngredient(String ingredients);

  /// No description provided for @claimReasonBasisUnknown.
  ///
  /// In en, this message translates to:
  /// **'The claim doesn\'t clearly say per 100 g or per serving, so it can\'t be checked against the table.'**
  String get claimReasonBasisUnknown;

  /// No description provided for @claimReasonBelowClaimed.
  ///
  /// In en, this message translates to:
  /// **'The nutrition table shows {value} g protein {basis, select, per_serving {per serving} other {per 100 g}}, below the {claimed} g claimed.'**
  String claimReasonBelowClaimed(String basis, String claimed, String value);

  /// No description provided for @claimReasonBelowMinimum.
  ///
  /// In en, this message translates to:
  /// **'Protein gives {value}% of the energy, below the {limit}% this claim needs.'**
  String claimReasonBelowMinimum(String limit, String value);

  /// No description provided for @claimReasonExceedsLimit.
  ///
  /// In en, this message translates to:
  /// **'The label shows {value} per 100 g/ml, above this claim\'s limit of {limit}.'**
  String claimReasonExceedsLimit(String limit, String value);

  /// No description provided for @claimReasonIngredientsUnknown.
  ///
  /// In en, this message translates to:
  /// **'The ingredients list is not available, so this claim can\'t be checked.'**
  String get claimReasonIngredientsUnknown;

  /// No description provided for @claimReasonNoStandard.
  ///
  /// In en, this message translates to:
  /// **'There is no standard to check this claim against.'**
  String get claimReasonNoStandard;

  /// No description provided for @claimReasonNutrientMissing.
  ///
  /// In en, this message translates to:
  /// **'The label does not show {nutrient}, so this claim can\'t be checked.'**
  String claimReasonNutrientMissing(String nutrient);

  /// No description provided for @claimReasonOk.
  ///
  /// In en, this message translates to:
  /// **'The label data is consistent with this claim.'**
  String get claimReasonOk;

  /// No description provided for @claimReasonOtherProteinSource.
  ///
  /// In en, this message translates to:
  /// **'The ingredients include another protein source: {ingredients}.'**
  String claimReasonOtherProteinSource(String ingredients);

  /// No description provided for @claimReasonRefinedSugarIngredient.
  ///
  /// In en, this message translates to:
  /// **'The ingredients include refined sugar: {ingredients}.'**
  String claimReasonRefinedSugarIngredient(String ingredients);

  /// No description provided for @claimReasonWheyNotListed.
  ///
  /// In en, this message translates to:
  /// **'Whey is not listed in the ingredients.'**
  String get claimReasonWheyNotListed;

  /// No description provided for @claimSourceOfProtein.
  ///
  /// In en, this message translates to:
  /// **'Source of protein'**
  String get claimSourceOfProtein;

  /// No description provided for @claimSugarFree.
  ///
  /// In en, this message translates to:
  /// **'Sugar free'**
  String get claimSugarFree;

  /// No description provided for @claimVerdictContradicted.
  ///
  /// In en, this message translates to:
  /// **'Label data contradicts this claim'**
  String get claimVerdictContradicted;

  /// No description provided for @claimVerdictSupported.
  ///
  /// In en, this message translates to:
  /// **'Label data supports this claim'**
  String get claimVerdictSupported;

  /// No description provided for @claimVerdictUnverifiable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t be checked from the label'**
  String get claimVerdictUnverifiable;

  /// No description provided for @claimWheyOnly.
  ///
  /// In en, this message translates to:
  /// **'100% whey'**
  String get claimWheyOnly;

  /// No description provided for @claimWheyProtein.
  ///
  /// In en, this message translates to:
  /// **'Whey protein'**
  String get claimWheyProtein;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @commonComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get commonComingSoon;

  /// No description provided for @commonDecreaseAmount.
  ///
  /// In en, this message translates to:
  /// **'Decrease amount'**
  String get commonDecreaseAmount;

  /// No description provided for @commonDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Information, not medical advice.'**
  String get commonDisclaimer;

  /// No description provided for @commonErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get commonErrorTitle;

  /// No description provided for @commonGoHome.
  ///
  /// In en, this message translates to:
  /// **'Go to the home page'**
  String get commonGoHome;

  /// No description provided for @commonIncreaseAmount.
  ///
  /// In en, this message translates to:
  /// **'Increase amount'**
  String get commonIncreaseAmount;

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get commonLoading;

  /// No description provided for @commonNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'The page you\'re looking for doesn\'t exist or has moved.'**
  String get commonNotFoundBody;

  /// No description provided for @commonOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get commonOpenSettings;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonRetry;

  /// No description provided for @commonSkipToContent.
  ///
  /// In en, this message translates to:
  /// **'Skip to content'**
  String get commonSkipToContent;

  /// No description provided for @compareBetterA.
  ///
  /// In en, this message translates to:
  /// **'The first product is better here'**
  String get compareBetterA;

  /// No description provided for @compareBetterB.
  ///
  /// In en, this message translates to:
  /// **'The second product is better here'**
  String get compareBetterB;

  /// No description provided for @compareBetterChip.
  ///
  /// In en, this message translates to:
  /// **'Better'**
  String get compareBetterChip;

  /// No description provided for @compareBetterSame.
  ///
  /// In en, this message translates to:
  /// **'About the same'**
  String get compareBetterSame;

  /// No description provided for @compareBetterUnknown.
  ///
  /// In en, this message translates to:
  /// **'Cannot compare: missing on a label'**
  String get compareBetterUnknown;

  /// No description provided for @comparePickBoth.
  ///
  /// In en, this message translates to:
  /// **'Choose two products to see them side by side.'**
  String get comparePickBoth;

  /// No description provided for @comparePickSecond.
  ///
  /// In en, this message translates to:
  /// **'Choose a product to compare with'**
  String get comparePickSecond;

  /// No description provided for @compareRowEnergyKcal.
  ///
  /// In en, this message translates to:
  /// **'Calories (per 100 g/ml)'**
  String get compareRowEnergyKcal;

  /// No description provided for @compareRowFiberG.
  ///
  /// In en, this message translates to:
  /// **'Fibre (per 100 g/ml)'**
  String get compareRowFiberG;

  /// No description provided for @compareRowGrade.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score (calculated by SmartNutri)'**
  String get compareRowGrade;

  /// No description provided for @compareRowProteinG.
  ///
  /// In en, this message translates to:
  /// **'Protein (per 100 g/ml)'**
  String get compareRowProteinG;

  /// No description provided for @compareRowSaltG.
  ///
  /// In en, this message translates to:
  /// **'Salt (per 100 g/ml)'**
  String get compareRowSaltG;

  /// No description provided for @compareRowSatFatG.
  ///
  /// In en, this message translates to:
  /// **'Saturated fat (per 100 g/ml)'**
  String get compareRowSatFatG;

  /// No description provided for @compareRowSugarsG.
  ///
  /// In en, this message translates to:
  /// **'Sugars (per 100 g/ml)'**
  String get compareRowSugarsG;

  /// No description provided for @compareSlotA.
  ///
  /// In en, this message translates to:
  /// **'Product A'**
  String get compareSlotA;

  /// No description provided for @compareSlotB.
  ///
  /// In en, this message translates to:
  /// **'Product B'**
  String get compareSlotB;

  /// No description provided for @compareSlotChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get compareSlotChange;

  /// No description provided for @compareSlotChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a product'**
  String get compareSlotChoose;

  /// No description provided for @compareTitle.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get compareTitle;

  /// No description provided for @conditionBuildMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get conditionBuildMuscle;

  /// No description provided for @conditionDiabetes.
  ///
  /// In en, this message translates to:
  /// **'Diabetes'**
  String get conditionDiabetes;

  /// No description provided for @conditionHypertension.
  ///
  /// In en, this message translates to:
  /// **'High blood pressure'**
  String get conditionHypertension;

  /// No description provided for @conditionPcos.
  ///
  /// In en, this message translates to:
  /// **'PCOS'**
  String get conditionPcos;

  /// No description provided for @conditionPrediabetes.
  ///
  /// In en, this message translates to:
  /// **'Prediabetes'**
  String get conditionPrediabetes;

  /// No description provided for @conditionWeightLoss.
  ///
  /// In en, this message translates to:
  /// **'Weight loss'**
  String get conditionWeightLoss;

  /// No description provided for @confirmAddIngredient.
  ///
  /// In en, this message translates to:
  /// **'Add an ingredient'**
  String get confirmAddIngredient;

  /// No description provided for @confirmAllergenStatement.
  ///
  /// In en, this message translates to:
  /// **'Allergen statement'**
  String get confirmAllergenStatement;

  /// No description provided for @confirmBasis.
  ///
  /// In en, this message translates to:
  /// **'Values on the pack are'**
  String get confirmBasis;

  /// No description provided for @confirmBasisOptionPer100g.
  ///
  /// In en, this message translates to:
  /// **'Per 100 g'**
  String get confirmBasisOptionPer100g;

  /// No description provided for @confirmBasisOptionPerServing.
  ///
  /// In en, this message translates to:
  /// **'Per serving'**
  String get confirmBasisOptionPerServing;

  /// No description provided for @confirmBrand.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get confirmBrand;

  /// No description provided for @confirmCategory.
  ///
  /// In en, this message translates to:
  /// **'Product type'**
  String get confirmCategory;

  /// No description provided for @confirmCategoryOptionBeverage.
  ///
  /// In en, this message translates to:
  /// **'Drink'**
  String get confirmCategoryOptionBeverage;

  /// No description provided for @confirmCategoryOptionCheese.
  ///
  /// In en, this message translates to:
  /// **'Cheese'**
  String get confirmCategoryOptionCheese;

  /// No description provided for @confirmCategoryOptionFat.
  ///
  /// In en, this message translates to:
  /// **'Oil, fat, nuts or seeds'**
  String get confirmCategoryOptionFat;

  /// No description provided for @confirmCategoryOptionGeneral.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get confirmCategoryOptionGeneral;

  /// No description provided for @confirmCategoryOptionSupplement.
  ///
  /// In en, this message translates to:
  /// **'Supplement (protein powder, whey, health supplement)'**
  String get confirmCategoryOptionSupplement;

  /// No description provided for @confirmCategoryOptionWater.
  ///
  /// In en, this message translates to:
  /// **'Packaged water'**
  String get confirmCategoryOptionWater;

  /// No description provided for @confirmCategorySuggestionSupplement.
  ///
  /// In en, this message translates to:
  /// **'The ingredients or the protein amount suggest this may be a supplement (protein powder or whey). If it is, pick Supplement as the type.'**
  String get confirmCategorySuggestionSupplement;

  /// No description provided for @confirmChooseRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose one to continue'**
  String get confirmChooseRequired;

  /// No description provided for @confirmClaims.
  ///
  /// In en, this message translates to:
  /// **'Claims on the pack'**
  String get confirmClaims;

  /// No description provided for @confirmClearStatementConfirm.
  ///
  /// In en, this message translates to:
  /// **'I checked the pack: this statement isn\'t printed'**
  String get confirmClearStatementConfirm;

  /// No description provided for @confirmConfirmValue.
  ///
  /// In en, this message translates to:
  /// **'Matches the pack'**
  String get confirmConfirmValue;

  /// No description provided for @confirmDerivedPerServing.
  ///
  /// In en, this message translates to:
  /// **'Worked out from a {serving} g serving'**
  String confirmDerivedPerServing(String serving);

  /// No description provided for @confirmFieldAddedSugarsG.
  ///
  /// In en, this message translates to:
  /// **'Added sugars (g)'**
  String get confirmFieldAddedSugarsG;

  /// No description provided for @confirmFieldCarbsG.
  ///
  /// In en, this message translates to:
  /// **'Carbohydrates (g)'**
  String get confirmFieldCarbsG;

  /// No description provided for @confirmFieldEnergyKcal.
  ///
  /// In en, this message translates to:
  /// **'Energy (kcal)'**
  String get confirmFieldEnergyKcal;

  /// No description provided for @confirmFieldFatG.
  ///
  /// In en, this message translates to:
  /// **'Total fat (g)'**
  String get confirmFieldFatG;

  /// No description provided for @confirmFieldFiberG.
  ///
  /// In en, this message translates to:
  /// **'Fibre (g)'**
  String get confirmFieldFiberG;

  /// No description provided for @confirmFieldProteinG.
  ///
  /// In en, this message translates to:
  /// **'Protein (g)'**
  String get confirmFieldProteinG;

  /// No description provided for @confirmFieldSaltG.
  ///
  /// In en, this message translates to:
  /// **'Salt (g)'**
  String get confirmFieldSaltG;

  /// No description provided for @confirmFieldSatFatG.
  ///
  /// In en, this message translates to:
  /// **'Saturated fat (g)'**
  String get confirmFieldSatFatG;

  /// No description provided for @confirmFieldSodiumMg.
  ///
  /// In en, this message translates to:
  /// **'Sodium (mg)'**
  String get confirmFieldSodiumMg;

  /// No description provided for @confirmFieldSugarsG.
  ///
  /// In en, this message translates to:
  /// **'Total sugars (g)'**
  String get confirmFieldSugarsG;

  /// No description provided for @confirmFieldTransFatG.
  ///
  /// In en, this message translates to:
  /// **'Trans fat (g)'**
  String get confirmFieldTransFatG;

  /// No description provided for @confirmIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get confirmIngredients;

  /// No description provided for @confirmLabelPhoto.
  ///
  /// In en, this message translates to:
  /// **'Your label photo. Tap to enlarge and check the values against it.'**
  String get confirmLabelPhoto;

  /// No description provided for @confirmLeaveBlankHint.
  ///
  /// In en, this message translates to:
  /// **'Leave blank if it isn\'t printed'**
  String get confirmLeaveBlankHint;

  /// No description provided for @confirmMayContainStatement.
  ///
  /// In en, this message translates to:
  /// **'May-contain statement'**
  String get confirmMayContainStatement;

  /// No description provided for @confirmName.
  ///
  /// In en, this message translates to:
  /// **'Product name'**
  String get confirmName;

  /// No description provided for @confirmNotMedicalAdvice.
  ///
  /// In en, this message translates to:
  /// **'Information, not medical advice.'**
  String get confirmNotMedicalAdvice;

  /// No description provided for @confirmOpenExisting.
  ///
  /// In en, this message translates to:
  /// **'Open the saved product'**
  String get confirmOpenExisting;

  /// No description provided for @confirmRemoveIngredient.
  ///
  /// In en, this message translates to:
  /// **'Remove this ingredient'**
  String get confirmRemoveIngredient;

  /// No description provided for @confirmSave.
  ///
  /// In en, this message translates to:
  /// **'Confirm and save'**
  String get confirmSave;

  /// No description provided for @confirmSectionAllergens.
  ///
  /// In en, this message translates to:
  /// **'Allergens'**
  String get confirmSectionAllergens;

  /// No description provided for @confirmSectionNutrition.
  ///
  /// In en, this message translates to:
  /// **'Nutrition table'**
  String get confirmSectionNutrition;

  /// No description provided for @confirmSectionPack.
  ///
  /// In en, this message translates to:
  /// **'Claims and marks on the pack'**
  String get confirmSectionPack;

  /// No description provided for @confirmSectionProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get confirmSectionProduct;

  /// No description provided for @confirmServingSize.
  ///
  /// In en, this message translates to:
  /// **'Serving size (g)'**
  String get confirmServingSize;

  /// No description provided for @confirmSodium.
  ///
  /// In en, this message translates to:
  /// **'Sodium'**
  String get confirmSodium;

  /// No description provided for @confirmSodiumUnit.
  ///
  /// In en, this message translates to:
  /// **'Sodium unit on the pack'**
  String get confirmSodiumUnit;

  /// No description provided for @confirmSodiumUnitOptionG.
  ///
  /// In en, this message translates to:
  /// **'g'**
  String get confirmSodiumUnitOptionG;

  /// No description provided for @confirmSodiumUnitOptionMg.
  ///
  /// In en, this message translates to:
  /// **'mg'**
  String get confirmSodiumUnitOptionMg;

  /// No description provided for @confirmSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check every value against the pack. Leave blank if not printed.'**
  String get confirmSubtitle;

  /// No description provided for @confirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Check the label values'**
  String get confirmTitle;

  /// No description provided for @confirmVegMarkNonVeg.
  ///
  /// In en, this message translates to:
  /// **'Non-vegetarian (brown mark)'**
  String get confirmVegMarkNonVeg;

  /// No description provided for @confirmVegMarkNone.
  ///
  /// In en, this message translates to:
  /// **'No mark on the pack'**
  String get confirmVegMarkNone;

  /// No description provided for @confirmVegMarkTitle.
  ///
  /// In en, this message translates to:
  /// **'Veg or non-veg mark'**
  String get confirmVegMarkTitle;

  /// No description provided for @confirmVegMarkVeg.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian (green mark)'**
  String get confirmVegMarkVeg;

  /// No description provided for @confirmWithheldHint.
  ///
  /// In en, this message translates to:
  /// **'Check this value on the pack, then tick to confirm it.'**
  String get confirmWithheldHint;

  /// No description provided for @consentAgree.
  ///
  /// In en, this message translates to:
  /// **'I agree'**
  String get consentAgree;

  /// No description provided for @consentAiOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional. Without it you still get every result, just no AI explanation.'**
  String get consentAiOptional;

  /// No description provided for @consentAiProcessingBody.
  ///
  /// In en, this message translates to:
  /// **'Allow SmartNutri to send a summary of each result, without names, to an AI service processed in India, to write a short explanation. The AI never decides a result.'**
  String get consentAiProcessingBody;

  /// No description provided for @consentAiProcessingTitle.
  ///
  /// In en, this message translates to:
  /// **'AI explanations'**
  String get consentAiProcessingTitle;

  /// No description provided for @consentDecline.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get consentDecline;

  /// No description provided for @consentGranted.
  ///
  /// In en, this message translates to:
  /// **'Agreed'**
  String get consentGranted;

  /// No description provided for @consentHealthDataBody.
  ///
  /// In en, this message translates to:
  /// **'SmartNutri uses the allergies, health conditions, goal, height and weight you enter to check products for each family member. This is information, not medical advice. You can withdraw this consent at any time.'**
  String get consentHealthDataBody;

  /// No description provided for @consentHealthDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Health data'**
  String get consentHealthDataTitle;

  /// No description provided for @consentNeedsUpdate.
  ///
  /// In en, this message translates to:
  /// **'Updated, please review'**
  String get consentNeedsUpdate;

  /// No description provided for @consentNotGranted.
  ///
  /// In en, this message translates to:
  /// **'Not agreed'**
  String get consentNotGranted;

  /// No description provided for @consentPromptBody.
  ///
  /// In en, this message translates to:
  /// **'To continue, please agree to the following. You can withdraw at any time from your profile.'**
  String get consentPromptBody;

  /// No description provided for @consentPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Your agreement is needed'**
  String get consentPromptTitle;

  /// No description provided for @consentRequiredNote.
  ///
  /// In en, this message translates to:
  /// **'Needed to save allergies, health conditions, a goal, height or weight.'**
  String get consentRequiredNote;

  /// No description provided for @consentRequiredToContinue.
  ///
  /// In en, this message translates to:
  /// **'Please review and agree to continue.'**
  String get consentRequiredToContinue;

  /// No description provided for @consentReviewAgree.
  ///
  /// In en, this message translates to:
  /// **'Review and agree'**
  String get consentReviewAgree;

  /// No description provided for @consentTermsBody.
  ///
  /// In en, this message translates to:
  /// **'I agree to the SmartNutri terms of use and privacy policy.'**
  String get consentTermsBody;

  /// No description provided for @consentTermsStepBody.
  ///
  /// In en, this message translates to:
  /// **'Please read our terms of use and privacy notice. You need to agree to them to check and scan products.'**
  String get consentTermsStepBody;

  /// No description provided for @consentTermsStepLeaveNote.
  ///
  /// In en, this message translates to:
  /// **'Don\'t want to agree? You can sign out, or delete your account from your profile.'**
  String get consentTermsStepLeaveNote;

  /// No description provided for @consentTermsStepReadPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy notice'**
  String get consentTermsStepReadPrivacy;

  /// No description provided for @consentTermsStepReadTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get consentTermsStepReadTerms;

  /// No description provided for @consentTermsStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you start'**
  String get consentTermsStepTitle;

  /// No description provided for @consentTermsStepUpdatedBody.
  ///
  /// In en, this message translates to:
  /// **'Our terms of use or privacy notice have changed. Please read them and agree again to keep checking and scanning products.'**
  String get consentTermsStepUpdatedBody;

  /// No description provided for @consentTermsStepUpdatedTitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ve updated our terms'**
  String get consentTermsStepUpdatedTitle;

  /// No description provided for @consentTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get consentTermsTitle;

  /// No description provided for @consentTermsWithdrawConfirm.
  ///
  /// In en, this message translates to:
  /// **'If you withdraw, you can\'t check or scan products until you agree again. Your saved data stays until you delete your account.'**
  String get consentTermsWithdrawConfirm;

  /// No description provided for @consentUpdateNote.
  ///
  /// In en, this message translates to:
  /// **'We\'ve updated this text. Please read it and agree again.'**
  String get consentUpdateNote;

  /// No description provided for @consentUpdatesBanner.
  ///
  /// In en, this message translates to:
  /// **'We\'ve updated some consent texts. Please review them.'**
  String get consentUpdatesBanner;

  /// No description provided for @consentWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw consent'**
  String get consentWithdraw;

  /// No description provided for @customFoodBarcode.
  ///
  /// In en, this message translates to:
  /// **'Barcode (optional)'**
  String get customFoodBarcode;

  /// No description provided for @customFoodBasisG.
  ///
  /// In en, this message translates to:
  /// **'Measured in grams'**
  String get customFoodBasisG;

  /// No description provided for @customFoodBasisMl.
  ///
  /// In en, this message translates to:
  /// **'Measured in millilitres'**
  String get customFoodBasisMl;

  /// No description provided for @customFoodBrand.
  ///
  /// In en, this message translates to:
  /// **'Brand (optional)'**
  String get customFoodBrand;

  /// No description provided for @customFoodDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete food'**
  String get customFoodDelete;

  /// No description provided for @customFoodDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this food? Meals you already logged keep their values.'**
  String get customFoodDeleteConfirm;

  /// No description provided for @customFoodDensity.
  ///
  /// In en, this message translates to:
  /// **'Grams in 1 ml (optional)'**
  String get customFoodDensity;

  /// No description provided for @customFoodDensityHint.
  ///
  /// In en, this message translates to:
  /// **'Needed to turn a katori, cup or glass into grams. Leave blank if you don\'t know it.'**
  String get customFoodDensityHint;

  /// No description provided for @customFoodFieldSalt.
  ///
  /// In en, this message translates to:
  /// **'Salt (g)'**
  String get customFoodFieldSalt;

  /// No description provided for @customFoodFieldSatFat.
  ///
  /// In en, this message translates to:
  /// **'Saturated fat (g)'**
  String get customFoodFieldSatFat;

  /// No description provided for @customFoodFieldSodium.
  ///
  /// In en, this message translates to:
  /// **'Sodium (mg)'**
  String get customFoodFieldSodium;

  /// No description provided for @customFoodFieldSugars.
  ///
  /// In en, this message translates to:
  /// **'Sugars (g)'**
  String get customFoodFieldSugars;

  /// No description provided for @customFoodHistoryKept.
  ///
  /// In en, this message translates to:
  /// **'Meals you already logged are unchanged.'**
  String get customFoodHistoryKept;

  /// No description provided for @customFoodName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get customFoodName;

  /// No description provided for @customFoodPortions.
  ///
  /// In en, this message translates to:
  /// **'Your own measures'**
  String get customFoodPortions;

  /// No description provided for @customFoodSave.
  ///
  /// In en, this message translates to:
  /// **'Save food'**
  String get customFoodSave;

  /// No description provided for @customFoodSaved.
  ///
  /// In en, this message translates to:
  /// **'Food saved'**
  String get customFoodSaved;

  /// No description provided for @customFoodServingSize.
  ///
  /// In en, this message translates to:
  /// **'Serving size'**
  String get customFoodServingSize;

  /// No description provided for @customFoodTitle.
  ///
  /// In en, this message translates to:
  /// **'My food'**
  String get customFoodTitle;

  /// No description provided for @diaryAdd.
  ///
  /// In en, this message translates to:
  /// **'Add food'**
  String get diaryAdd;

  /// No description provided for @diaryAddRecentFavourites.
  ///
  /// In en, this message translates to:
  /// **'Recent and favourites'**
  String get diaryAddRecentFavourites;

  /// No description provided for @diaryAddShort.
  ///
  /// In en, this message translates to:
  /// **'+ Add'**
  String get diaryAddShort;

  /// No description provided for @diaryAddToSlot.
  ///
  /// In en, this message translates to:
  /// **'Add to {slot}'**
  String diaryAddToSlot(String slot);

  /// No description provided for @diaryConsumed.
  ///
  /// In en, this message translates to:
  /// **'Eaten'**
  String get diaryConsumed;

  /// No description provided for @diaryCopied.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {# item copied} other {# items copied}}'**
  String diaryCopied(num count);

  /// No description provided for @diaryCopyDay.
  ///
  /// In en, this message translates to:
  /// **'Copy a day'**
  String get diaryCopyDay;

  /// No description provided for @diaryCopyMeal.
  ///
  /// In en, this message translates to:
  /// **'Copy this meal'**
  String get diaryCopyMeal;

  /// No description provided for @diaryCopyPickDay.
  ///
  /// In en, this message translates to:
  /// **'Pick a day'**
  String get diaryCopyPickDay;

  /// No description provided for @diaryCopyPickMeal.
  ///
  /// In en, this message translates to:
  /// **'Pick a meal'**
  String get diaryCopyPickMeal;

  /// No description provided for @diaryCopyTo.
  ///
  /// In en, this message translates to:
  /// **'Copy to…'**
  String get diaryCopyTo;

  /// No description provided for @diaryCopyYesterday.
  ///
  /// In en, this message translates to:
  /// **'Copy yesterday'**
  String get diaryCopyYesterday;

  /// No description provided for @diaryDelete.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get diaryDelete;

  /// No description provided for @diaryDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this item from your diary?'**
  String get diaryDeleteConfirm;

  /// No description provided for @diaryDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Information, not medical advice. Daily guides are estimates and are pending clinician review.'**
  String get diaryDisclaimer;

  /// No description provided for @diaryEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get diaryEdit;

  /// No description provided for @diaryEmptyDay.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet.'**
  String get diaryEmptyDay;

  /// No description provided for @diaryEyeHide.
  ///
  /// In en, this message translates to:
  /// **'Hide numbers'**
  String get diaryEyeHide;

  /// No description provided for @diaryEyeShow.
  ///
  /// In en, this message translates to:
  /// **'Show numbers'**
  String get diaryEyeShow;

  /// No description provided for @diaryGramsLine.
  ///
  /// In en, this message translates to:
  /// **'{grams} g'**
  String diaryGramsLine(String grams);

  /// No description provided for @diaryHiddenNumbers.
  ///
  /// In en, this message translates to:
  /// **'Numbers are hidden. You can change this in settings.'**
  String get diaryHiddenNumbers;

  /// No description provided for @diaryIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some items don\'t show this value, so the real total may be higher.'**
  String get diaryIncomplete;

  /// No description provided for @diaryLeft.
  ///
  /// In en, this message translates to:
  /// **'{value} left'**
  String diaryLeft(String value);

  /// No description provided for @diaryMarkPartial.
  ///
  /// In en, this message translates to:
  /// **'Mark as partly logged'**
  String get diaryMarkPartial;

  /// No description provided for @diaryMealMenu.
  ///
  /// In en, this message translates to:
  /// **'Meal options'**
  String get diaryMealMenu;

  /// No description provided for @diaryMove.
  ///
  /// In en, this message translates to:
  /// **'Move to another meal'**
  String get diaryMove;

  /// No description provided for @diaryNextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get diaryNextDay;

  /// No description provided for @diaryNoGuide.
  ///
  /// In en, this message translates to:
  /// **'Set up your daily guide, or just log food.'**
  String get diaryNoGuide;

  /// No description provided for @diaryOfTarget.
  ///
  /// In en, this message translates to:
  /// **'{eaten} of {target}'**
  String diaryOfTarget(String eaten, String target);

  /// No description provided for @diaryOver.
  ///
  /// In en, this message translates to:
  /// **'{value} over'**
  String diaryOver(String value);

  /// No description provided for @diaryPartialBadge.
  ///
  /// In en, this message translates to:
  /// **'Partly logged'**
  String get diaryPartialBadge;

  /// No description provided for @diaryPartialNote.
  ///
  /// In en, this message translates to:
  /// **'Partly logged days are left out of weekly averages.'**
  String get diaryPartialNote;

  /// No description provided for @diaryPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get diaryPickDate;

  /// No description provided for @diaryPortionLine.
  ///
  /// In en, this message translates to:
  /// **'{quantity} {unit} · {grams} g'**
  String diaryPortionLine(String grams, String quantity, String unit);

  /// No description provided for @diaryPortionLineMl.
  ///
  /// In en, this message translates to:
  /// **'{quantity} {unit} · {amount} ml'**
  String diaryPortionLineMl(String amount, String quantity, String unit);

  /// No description provided for @diaryPrevDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get diaryPrevDay;

  /// No description provided for @diaryQuickAddCarbs.
  ///
  /// In en, this message translates to:
  /// **'Carbs (g)'**
  String get diaryQuickAddCarbs;

  /// No description provided for @diaryQuickAddEnergy.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get diaryQuickAddEnergy;

  /// No description provided for @diaryQuickAddFat.
  ///
  /// In en, this message translates to:
  /// **'Fat (g)'**
  String get diaryQuickAddFat;

  /// No description provided for @diaryQuickAddFibre.
  ///
  /// In en, this message translates to:
  /// **'Fibre (g)'**
  String get diaryQuickAddFibre;

  /// No description provided for @diaryQuickAddName.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get diaryQuickAddName;

  /// No description provided for @diaryQuickAddNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get diaryQuickAddNameLabel;

  /// No description provided for @diaryQuickAddProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein (g)'**
  String get diaryQuickAddProtein;

  /// No description provided for @diaryQuickAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get diaryQuickAddTitle;

  /// No description provided for @diaryQuickBadge.
  ///
  /// In en, this message translates to:
  /// **'Entered by you'**
  String get diaryQuickBadge;

  /// No description provided for @diaryRemaining.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get diaryRemaining;

  /// No description provided for @diaryServingsLine.
  ///
  /// In en, this message translates to:
  /// **'{servings, plural, one {# serving} other {# servings}} · {grams} g'**
  String diaryServingsLine(String grams, num servings);

  /// No description provided for @diaryShareWeek.
  ///
  /// In en, this message translates to:
  /// **'Share this week'**
  String get diaryShareWeek;

  /// No description provided for @diarySlotBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get diarySlotBreakfast;

  /// No description provided for @diarySlotDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get diarySlotDinner;

  /// No description provided for @diarySlotLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get diarySlotLunch;

  /// No description provided for @diarySlotSnack.
  ///
  /// In en, this message translates to:
  /// **'Snacks'**
  String get diarySlotSnack;

  /// No description provided for @diarySlotsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a meal'**
  String get diarySlotsAdd;

  /// No description provided for @diarySlotsDuplicate.
  ///
  /// In en, this message translates to:
  /// **'You already have a meal with this name.'**
  String get diarySlotsDuplicate;

  /// No description provided for @diarySlotsLastActive.
  ///
  /// In en, this message translates to:
  /// **'Keep at least one meal.'**
  String get diarySlotsLastActive;

  /// No description provided for @diarySlotsLimit.
  ///
  /// In en, this message translates to:
  /// **'You can have up to {max} meals.'**
  String diarySlotsLimit(String max);

  /// No description provided for @diarySlotsManage.
  ///
  /// In en, this message translates to:
  /// **'Edit meals'**
  String get diarySlotsManage;

  /// No description provided for @diarySlotsMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move {title} down'**
  String diarySlotsMoveDown(String title);

  /// No description provided for @diarySlotsMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move {title} up'**
  String diarySlotsMoveUp(String title);

  /// No description provided for @diarySlotsNameHint.
  ///
  /// In en, this message translates to:
  /// **'Names you type are kept exactly as you type them.'**
  String get diarySlotsNameHint;

  /// No description provided for @diarySlotsPickAgain.
  ///
  /// In en, this message translates to:
  /// **'That meal was removed. Please pick another meal for this item.'**
  String get diarySlotsPickAgain;

  /// No description provided for @diarySlotsRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove this meal'**
  String get diarySlotsRemove;

  /// No description provided for @diarySlotsRemoveNote.
  ///
  /// In en, this message translates to:
  /// **'Food you already logged here stays in your diary.'**
  String get diarySlotsRemoveNote;

  /// No description provided for @diarySlotsRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed meal'**
  String get diarySlotsRemoved;

  /// No description provided for @diarySlotsRemovedBadge.
  ///
  /// In en, this message translates to:
  /// **'Removed meal'**
  String get diarySlotsRemovedBadge;

  /// No description provided for @diarySlotsRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get diarySlotsRename;

  /// No description provided for @diarySlotsReorder.
  ///
  /// In en, this message translates to:
  /// **'Change order'**
  String get diarySlotsReorder;

  /// No description provided for @diarySlotsResetName.
  ///
  /// In en, this message translates to:
  /// **'Use the original name'**
  String get diarySlotsResetName;

  /// No description provided for @diarySlotsTimeEnd.
  ///
  /// In en, this message translates to:
  /// **'End time'**
  String get diarySlotsTimeEnd;

  /// No description provided for @diarySlotsTimeStart.
  ///
  /// In en, this message translates to:
  /// **'Start time'**
  String get diarySlotsTimeStart;

  /// No description provided for @diarySlotsTimeWindow.
  ///
  /// In en, this message translates to:
  /// **'Usual time (optional)'**
  String get diarySlotsTimeWindow;

  /// No description provided for @diarySlotsTimeWindowHint.
  ///
  /// In en, this message translates to:
  /// **'We use this to suggest a meal when you add food.'**
  String get diarySlotsTimeWindowHint;

  /// No description provided for @diaryTargetsConsent.
  ///
  /// In en, this message translates to:
  /// **'To see your daily guide, allow SmartNutri to use your health details.'**
  String get diaryTargetsConsent;

  /// No description provided for @diaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get diaryTitle;

  /// No description provided for @diaryToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get diaryToday;

  /// No description provided for @diaryViewDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get diaryViewDay;

  /// No description provided for @diaryViewProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get diaryViewProgress;

  /// No description provided for @diaryWaitingSync.
  ///
  /// In en, this message translates to:
  /// **'Waiting to sync'**
  String get diaryWaitingSync;

  /// No description provided for @diaryWeekAtLeast.
  ///
  /// In en, this message translates to:
  /// **'At least {value}'**
  String diaryWeekAtLeast(String value);

  /// No description provided for @diaryWeekAverage.
  ///
  /// In en, this message translates to:
  /// **'Average over {days, plural, one {# logged day} other {# logged days}}'**
  String diaryWeekAverage(num days);

  /// No description provided for @diaryWeekProteinDays.
  ///
  /// In en, this message translates to:
  /// **'Protein guide reached on {met} of {days} logged days'**
  String diaryWeekProteinDays(String days, String met);

  /// No description provided for @diaryWeekTitle.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get diaryWeekTitle;

  /// No description provided for @dietEggetarian.
  ///
  /// In en, this message translates to:
  /// **'Eggetarian'**
  String get dietEggetarian;

  /// No description provided for @dietJain.
  ///
  /// In en, this message translates to:
  /// **'Jain'**
  String get dietJain;

  /// No description provided for @dietNonVeg.
  ///
  /// In en, this message translates to:
  /// **'Non-vegetarian'**
  String get dietNonVeg;

  /// No description provided for @dietVeg.
  ///
  /// In en, this message translates to:
  /// **'Vegetarian'**
  String get dietVeg;

  /// No description provided for @dietVegan.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get dietVegan;

  /// No description provided for @errorAdaptiveNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'This option isn\'t available yet.'**
  String get errorAdaptiveNotEnabled;

  /// No description provided for @errorAiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice answers are unavailable right now. Please try again later.'**
  String get errorAiUnavailable;

  /// No description provided for @errorAudioTooLarge.
  ///
  /// In en, this message translates to:
  /// **'That recording is too large. Please ask a shorter question.'**
  String get errorAudioTooLarge;

  /// No description provided for @errorAudioTooLong.
  ///
  /// In en, this message translates to:
  /// **'That recording is longer than 30 seconds. Please ask a shorter question.'**
  String get errorAudioTooLong;

  /// No description provided for @errorAudioUnsupported.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t play that recording. Please try again.'**
  String get errorAudioUnsupported;

  /// No description provided for @errorAuthInvalid.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Please sign in again.'**
  String get errorAuthInvalid;

  /// No description provided for @errorAuthRequired.
  ///
  /// In en, this message translates to:
  /// **'Please sign in.'**
  String get errorAuthRequired;

  /// No description provided for @errorBarcodeAlreadyUsed.
  ///
  /// In en, this message translates to:
  /// **'You already have a food with this barcode.'**
  String get errorBarcodeAlreadyUsed;

  /// No description provided for @errorBetaFull.
  ///
  /// In en, this message translates to:
  /// **'SmartNutri\'s free beta is full right now. Thank you for your interest — please check back soon.'**
  String get errorBetaFull;

  /// No description provided for @errorBodyFatOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Please enter a body fat percentage between 3 and 70.'**
  String get errorBodyFatOutOfRange;

  /// No description provided for @errorConsentRequired.
  ///
  /// In en, this message translates to:
  /// **'To save allergies, health conditions, a goal, height or weight, please agree to health data processing first.'**
  String get errorConsentRequired;

  /// No description provided for @errorConsentVersionMismatch.
  ///
  /// In en, this message translates to:
  /// **'This consent text has been updated. Please reload and review it again.'**
  String get errorConsentVersionMismatch;

  /// No description provided for @errorCopySourceEmpty.
  ///
  /// In en, this message translates to:
  /// **'There is nothing to copy there.'**
  String get errorCopySourceEmpty;

  /// No description provided for @errorCopyTooMany.
  ///
  /// In en, this message translates to:
  /// **'That is too many items to copy at once. Copy one meal at a time.'**
  String get errorCopyTooMany;

  /// No description provided for @errorCustomFoodNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find that food of yours.'**
  String get errorCustomFoodNotFound;

  /// No description provided for @errorCustomFoodNutrientsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add the energy, or at least one of protein, carbs or fat.'**
  String get errorCustomFoodNutrientsEmpty;

  /// No description provided for @errorDateInFuture.
  ///
  /// In en, this message translates to:
  /// **'That date hasn\'t happened yet.'**
  String get errorDateInFuture;

  /// No description provided for @errorDateRangeTooLong.
  ///
  /// In en, this message translates to:
  /// **'Please choose a range of up to 400 days.'**
  String get errorDateRangeTooLong;

  /// No description provided for @errorDateTooOld.
  ///
  /// In en, this message translates to:
  /// **'You can only add to the last 30 days.'**
  String get errorDateTooOld;

  /// No description provided for @errorDeletionIncomplete.
  ///
  /// In en, this message translates to:
  /// **'We could not finish deleting your account. Please try again; nothing you deleted will come back.'**
  String get errorDeletionIncomplete;

  /// No description provided for @errorDiaryMemberNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'Daily guides are only available for your own profile for now.'**
  String get errorDiaryMemberNotEnabled;

  /// No description provided for @errorEatenAtOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Choose a time within the last 30 days.'**
  String get errorEatenAtOutOfRange;

  /// No description provided for @errorExtractionFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t read this label. Try another photo or enter the details manually.'**
  String get errorExtractionFailed;

  /// No description provided for @errorExtractionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Label reading is unavailable right now. Try again later or enter the details manually.'**
  String get errorExtractionUnavailable;

  /// No description provided for @errorFatPctOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Please choose a share of calories from fat between 20% and 30%.'**
  String get errorFatPctOutOfRange;

  /// No description provided for @errorFavouriteLimit.
  ///
  /// In en, this message translates to:
  /// **'You can keep up to 200 favourites. Remove one to add another.'**
  String get errorFavouriteLimit;

  /// No description provided for @errorFavouriteNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find that favourite.'**
  String get errorFavouriteNotFound;

  /// No description provided for @errorFollowUpWithoutType.
  ///
  /// In en, this message translates to:
  /// **'Please check your answers and try again.'**
  String get errorFollowUpWithoutType;

  /// No description provided for @errorFoodNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find that food.'**
  String get errorFoodNotFound;

  /// No description provided for @errorFoodRetired.
  ///
  /// In en, this message translates to:
  /// **'We no longer offer this dish, so it can\'t be added again. Your earlier entries are unchanged.'**
  String get errorFoodRetired;

  /// No description provided for @errorForbidden.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have access to this.'**
  String get errorForbidden;

  /// No description provided for @errorGoalNotAllowedMinor.
  ///
  /// In en, this message translates to:
  /// **'Daily guides are for adults. You can still log food.'**
  String get errorGoalNotAllowedMinor;

  /// No description provided for @errorGoalNotAllowedUnderweight.
  ///
  /// In en, this message translates to:
  /// **'We can help you keep a steady weight instead.'**
  String get errorGoalNotAllowedUnderweight;

  /// No description provided for @errorGoalSettingsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Set up your daily guide first.'**
  String get errorGoalSettingsNotFound;

  /// No description provided for @errorHttpError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorHttpError;

  /// No description provided for @errorImageQualityLow.
  ///
  /// In en, this message translates to:
  /// **'This photo is hard to read. Please take it again.'**
  String get errorImageQualityLow;

  /// No description provided for @errorImageTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This photo is too large. Please use a photo under 8 MB.'**
  String get errorImageTooLarge;

  /// No description provided for @errorImplausibleValue.
  ///
  /// In en, this message translates to:
  /// **'Some values don\'t look right. Please check the highlighted fields, or leave them blank.'**
  String get errorImplausibleValue;

  /// No description provided for @errorInternalError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorInternalError;

  /// No description provided for @errorInvalidBarcode.
  ///
  /// In en, this message translates to:
  /// **'That doesn\'t look like a valid barcode.'**
  String get errorInvalidBarcode;

  /// No description provided for @errorInvalidProductRef.
  ///
  /// In en, this message translates to:
  /// **'Choose a product to check.'**
  String get errorInvalidProductRef;

  /// No description provided for @errorMealNotFound.
  ///
  /// In en, this message translates to:
  /// **'That food log wasn\'t found.'**
  String get errorMealNotFound;

  /// No description provided for @errorMealSlotArchived.
  ///
  /// In en, this message translates to:
  /// **'That meal has been removed. Pick another meal.'**
  String get errorMealSlotArchived;

  /// No description provided for @errorMealSlotLabelDuplicate.
  ///
  /// In en, this message translates to:
  /// **'You already have a meal with this name.'**
  String get errorMealSlotLabelDuplicate;

  /// No description provided for @errorMealSlotLastActive.
  ///
  /// In en, this message translates to:
  /// **'You need at least one meal.'**
  String get errorMealSlotLastActive;

  /// No description provided for @errorMealSlotLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You can have at most 6 active meals. Remove one first.'**
  String get errorMealSlotLimitReached;

  /// No description provided for @errorMealSlotNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find that meal.'**
  String get errorMealSlotNotFound;

  /// No description provided for @errorMemberLimit.
  ///
  /// In en, this message translates to:
  /// **'You can add up to 10 family members.'**
  String get errorMemberLimit;

  /// No description provided for @errorMemberNotFound.
  ///
  /// In en, this message translates to:
  /// **'That family member wasn\'t found.'**
  String get errorMemberNotFound;

  /// No description provided for @errorMethodNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This action isn\'t supported. Please update the app.'**
  String get errorMethodNotAllowed;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection.'**
  String get errorNetwork;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'Not found.'**
  String get errorNotFound;

  /// No description provided for @errorOffUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The product database is busy right now. Please try again in a moment.'**
  String get errorOffUnavailable;

  /// No description provided for @errorPayloadTooLarge.
  ///
  /// In en, this message translates to:
  /// **'That request is too large. Please try again with less.'**
  String get errorPayloadTooLarge;

  /// No description provided for @errorPhoneOtpDisabled.
  ///
  /// In en, this message translates to:
  /// **'Phone sign-in is not available yet. Please sign in with email or Google.'**
  String get errorPhoneOtpDisabled;

  /// No description provided for @errorPortionRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose how much was eaten: servings or grams.'**
  String get errorPortionRequired;

  /// No description provided for @errorPrimaryMember.
  ///
  /// In en, this message translates to:
  /// **'Your own profile can\'t be removed.'**
  String get errorPrimaryMember;

  /// No description provided for @errorProductExists.
  ///
  /// In en, this message translates to:
  /// **'This product is already saved.'**
  String get errorProductExists;

  /// No description provided for @errorProductNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find this product yet.'**
  String get errorProductNotFound;

  /// No description provided for @errorQuantityOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'That amount is too large or too small. Check the number and try again.'**
  String get errorQuantityOutOfRange;

  /// No description provided for @errorQuickAddEnergyRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the calories to add this.'**
  String get errorQuickAddEnergyRequired;

  /// No description provided for @errorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait a moment.'**
  String get errorRateLimited;

  /// No description provided for @errorRateLimitedScans.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached today\'s label-scan limit.'**
  String get errorRateLimitedScans;

  /// No description provided for @errorRateLimitedVoice.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached today\'s voice-question limit.'**
  String get errorRateLimitedVoice;

  /// No description provided for @errorRateNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'That pace isn\'t available. Please pick one of the options shown.'**
  String get errorRateNotAllowed;

  /// No description provided for @errorRecipeIngredientLimit.
  ///
  /// In en, this message translates to:
  /// **'A recipe can have 1 to 50 ingredients.'**
  String get errorRecipeIngredientLimit;

  /// No description provided for @errorRecipeNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find that recipe.'**
  String get errorRecipeNotFound;

  /// No description provided for @errorRecipeWeightInvalid.
  ///
  /// In en, this message translates to:
  /// **'The recipe weight doesn\'t look right. Check the cooked weight.'**
  String get errorRecipeWeightInvalid;

  /// No description provided for @errorScanImageNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find that photo. Please take or upload it again.'**
  String get errorScanImageNotFound;

  /// No description provided for @errorScanNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find that label scan. Please scan the label again.'**
  String get errorScanNotFound;

  /// No description provided for @errorSearchQueryTooShort.
  ///
  /// In en, this message translates to:
  /// **'Type at least 3 letters to search.'**
  String get errorSearchQueryTooShort;

  /// No description provided for @errorServingSizeUnknown.
  ///
  /// In en, this message translates to:
  /// **'This pack doesn\'t show a serving size. Enter the amount in grams.'**
  String get errorServingSizeUnknown;

  /// No description provided for @errorStorageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t handle the photo right now. Please try again in a moment.'**
  String get errorStorageUnavailable;

  /// No description provided for @errorTargetWeightTooLow.
  ///
  /// In en, this message translates to:
  /// **'Please choose a higher target weight.'**
  String get errorTargetWeightTooLow;

  /// No description provided for @errorTimezoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'That time zone isn\'t recognised.'**
  String get errorTimezoneInvalid;

  /// No description provided for @errorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Please sign in.'**
  String get errorUnauthorized;

  /// No description provided for @errorUnitGramsUnknown.
  ///
  /// In en, this message translates to:
  /// **'We don\'t know the grams for this measure yet. Enter grams, or set your own value.'**
  String get errorUnitGramsUnknown;

  /// No description provided for @errorUnitNotSupported.
  ///
  /// In en, this message translates to:
  /// **'That measure isn\'t available here. Choose another.'**
  String get errorUnitNotSupported;

  /// No description provided for @errorUnsupportedImage.
  ///
  /// In en, this message translates to:
  /// **'Please use a JPEG, PNG or WebP photo.'**
  String get errorUnsupportedImage;

  /// No description provided for @errorUserTypeNotSelected.
  ///
  /// In en, this message translates to:
  /// **'Pick one of the options you chose for yourself.'**
  String get errorUserTypeNotSelected;

  /// No description provided for @errorUserTypesNotFound.
  ///
  /// In en, this message translates to:
  /// **'Tell us what brings you to SmartNutri first.'**
  String get errorUserTypesNotFound;

  /// No description provided for @errorValidationError.
  ///
  /// In en, this message translates to:
  /// **'Please check the highlighted fields.'**
  String get errorValidationError;

  /// No description provided for @errorVoiceNotUnderstood.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t hear a question. Please hold the button and speak clearly.'**
  String get errorVoiceNotUnderstood;

  /// No description provided for @errorWeightNeedsConfirm.
  ///
  /// In en, this message translates to:
  /// **'This weight is quite different from your last one. Please confirm it.'**
  String get errorWeightNeedsConfirm;

  /// No description provided for @errorWeightNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find that weigh-in.'**
  String get errorWeightNotFound;

  /// No description provided for @errorWeightOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a weight between 2 and 300 kg.'**
  String get errorWeightOutOfRange;

  /// No description provided for @explanationAiNote.
  ///
  /// In en, this message translates to:
  /// **'Written by AI from the results above. It never changes a result.'**
  String get explanationAiNote;

  /// No description provided for @explanationFallbackTip1.
  ///
  /// In en, this message translates to:
  /// **'Compare the labels of similar products and choose the one with less sugar and salt.'**
  String get explanationFallbackTip1;

  /// No description provided for @explanationFallbackTip2.
  ///
  /// In en, this message translates to:
  /// **'Check the serving size on the pack: the label values are per 100 g or 100 ml.'**
  String get explanationFallbackTip2;

  /// No description provided for @explanationFallbackTip3.
  ///
  /// In en, this message translates to:
  /// **'If you have a health condition, ask your doctor or a dietitian before making changes.'**
  String get explanationFallbackTip3;

  /// No description provided for @explanationSourceFallbackNote.
  ///
  /// In en, this message translates to:
  /// **'The AI explanation isn\'t available right now, so this summary comes from our rules.'**
  String get explanationSourceFallbackNote;

  /// No description provided for @explanationTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get explanationTipsTitle;

  /// No description provided for @explanationTitle.
  ///
  /// In en, this message translates to:
  /// **'Why this result'**
  String get explanationTitle;

  /// No description provided for @familyBody.
  ///
  /// In en, this message translates to:
  /// **'Add each family member with their age, allergies and diet, so every result is about them.'**
  String get familyBody;

  /// No description provided for @familyComingSoonBody.
  ///
  /// In en, this message translates to:
  /// **'Add each person\'s age, allergies and diet to get a result for each of them.'**
  String get familyComingSoonBody;

  /// No description provided for @familyComingSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Family profiles are coming soon'**
  String get familyComingSoonTitle;

  /// No description provided for @familyTitle.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get familyTitle;

  /// No description provided for @favouritesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add to favourites'**
  String get favouritesAdd;

  /// No description provided for @favouritesAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to favourites'**
  String get favouritesAdded;

  /// No description provided for @favouritesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No favourites yet'**
  String get favouritesEmpty;

  /// No description provided for @favouritesLimit.
  ///
  /// In en, this message translates to:
  /// **'You can keep up to 200 favourites.'**
  String get favouritesLimit;

  /// No description provided for @favouritesLogAgain.
  ///
  /// In en, this message translates to:
  /// **'Log again'**
  String get favouritesLogAgain;

  /// No description provided for @favouritesMealItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {# item} other {# items}}'**
  String favouritesMealItems(num count);

  /// No description provided for @favouritesMealName.
  ///
  /// In en, this message translates to:
  /// **'Meal name'**
  String get favouritesMealName;

  /// No description provided for @favouritesMealNameHint.
  ///
  /// In en, this message translates to:
  /// **'Names you type are kept exactly as you type them.'**
  String get favouritesMealNameHint;

  /// No description provided for @favouritesRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from favourites'**
  String get favouritesRemove;

  /// No description provided for @favouritesSaveMeal.
  ///
  /// In en, this message translates to:
  /// **'Save as favourite meal'**
  String get favouritesSaveMeal;

  /// No description provided for @foodsBlankIsUnknown.
  ///
  /// In en, this message translates to:
  /// **'Leave blank if you don\'t know. Blank is never counted as 0.'**
  String get foodsBlankIsUnknown;

  /// No description provided for @foodsDishIngredients.
  ///
  /// In en, this message translates to:
  /// **'Made with'**
  String get foodsDishIngredients;

  /// No description provided for @foodsFavourites.
  ///
  /// In en, this message translates to:
  /// **'Favourites'**
  String get foodsFavourites;

  /// No description provided for @foodsGroupIndian.
  ///
  /// In en, this message translates to:
  /// **'Indian foods'**
  String get foodsGroupIndian;

  /// No description provided for @foodsGroupMine.
  ///
  /// In en, this message translates to:
  /// **'My foods and recipes'**
  String get foodsGroupMine;

  /// No description provided for @foodsGroupPackaged.
  ///
  /// In en, this message translates to:
  /// **'Packaged products'**
  String get foodsGroupPackaged;

  /// No description provided for @foodsKindCustomFood.
  ///
  /// In en, this message translates to:
  /// **'My food'**
  String get foodsKindCustomFood;

  /// No description provided for @foodsKindDish.
  ///
  /// In en, this message translates to:
  /// **'Dish'**
  String get foodsKindDish;

  /// No description provided for @foodsKindFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get foodsKindFood;

  /// No description provided for @foodsKindProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get foodsKindProduct;

  /// No description provided for @foodsKindRecipe.
  ///
  /// In en, this message translates to:
  /// **'Recipe'**
  String get foodsKindRecipe;

  /// No description provided for @foodsLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get foodsLoadMore;

  /// No description provided for @foodsMyFoods.
  ///
  /// In en, this message translates to:
  /// **'My foods and recipes'**
  String get foodsMyFoods;

  /// No description provided for @foodsNewFood.
  ///
  /// In en, this message translates to:
  /// **'New food'**
  String get foodsNewFood;

  /// No description provided for @foodsNewRecipe.
  ///
  /// In en, this message translates to:
  /// **'New recipe'**
  String get foodsNewRecipe;

  /// No description provided for @foodsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No foods found. Try another word, or use quick add.'**
  String get foodsNoResults;

  /// No description provided for @foodsNotKnown.
  ///
  /// In en, this message translates to:
  /// **'Not known'**
  String get foodsNotKnown;

  /// No description provided for @foodsPartialResults.
  ///
  /// In en, this message translates to:
  /// **'Some results couldn\'t load. Try again.'**
  String get foodsPartialResults;

  /// No description provided for @foodsPortionQuantity.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get foodsPortionQuantity;

  /// No description provided for @foodsPortionSave.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get foodsPortionSave;

  /// No description provided for @foodsPortionTitle.
  ///
  /// In en, this message translates to:
  /// **'How much?'**
  String get foodsPortionTitle;

  /// No description provided for @foodsPreviewNote.
  ///
  /// In en, this message translates to:
  /// **'Estimate. The saved values come from SmartNutri.'**
  String get foodsPreviewNote;

  /// No description provided for @foodsQuickAdd.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get foodsQuickAdd;

  /// No description provided for @foodsRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get foodsRecent;

  /// No description provided for @foodsReviewPending.
  ///
  /// In en, this message translates to:
  /// **'Household measures and Indian dishes are pending dietitian review.'**
  String get foodsReviewPending;

  /// No description provided for @foodsSearchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search foods, dishes or brands'**
  String get foodsSearchPlaceholder;

  /// No description provided for @foodsValuesPer100g.
  ///
  /// In en, this message translates to:
  /// **'Values per 100 g'**
  String get foodsValuesPer100g;

  /// No description provided for @foodsValuesPer100ml.
  ///
  /// In en, this message translates to:
  /// **'Values per 100 ml'**
  String get foodsValuesPer100ml;

  /// No description provided for @foodsValuesPerServing.
  ///
  /// In en, this message translates to:
  /// **'Values per serving'**
  String get foodsValuesPerServing;

  /// No description provided for @footerLinksLabel.
  ///
  /// In en, this message translates to:
  /// **'About SmartNutri'**
  String get footerLinksLabel;

  /// No description provided for @footerTagline.
  ///
  /// In en, this message translates to:
  /// **'Packaged-food information for Indian families.'**
  String get footerTagline;

  /// No description provided for @goalBuildMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get goalBuildMuscle;

  /// No description provided for @goalHealthyEating.
  ///
  /// In en, this message translates to:
  /// **'Eat healthier'**
  String get goalHealthyEating;

  /// No description provided for @goalWeightGain.
  ///
  /// In en, this message translates to:
  /// **'Gain weight'**
  String get goalWeightGain;

  /// No description provided for @goalWeightLoss.
  ///
  /// In en, this message translates to:
  /// **'Lose weight'**
  String get goalWeightLoss;

  /// No description provided for @goodbyeAction.
  ///
  /// In en, this message translates to:
  /// **'Back to sign in'**
  String get goodbyeAction;

  /// No description provided for @goodbyeBody.
  ///
  /// In en, this message translates to:
  /// **'Your account and its data have been deleted, and you have been signed out. Thank you for trying SmartNutri.'**
  String get goodbyeBody;

  /// No description provided for @goodbyeMetaTitle.
  ///
  /// In en, this message translates to:
  /// **'Account deleted'**
  String get goodbyeMetaTitle;

  /// No description provided for @goodbyeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted'**
  String get goodbyeTitle;

  /// No description provided for @highInFat.
  ///
  /// In en, this message translates to:
  /// **'High in fat'**
  String get highInFat;

  /// No description provided for @highInPercentOfLimit.
  ///
  /// In en, this message translates to:
  /// **'{pct}% of the limit'**
  String highInPercentOfLimit(String pct);

  /// No description provided for @highInSalt.
  ///
  /// In en, this message translates to:
  /// **'High in salt'**
  String get highInSalt;

  /// No description provided for @highInSatFat.
  ///
  /// In en, this message translates to:
  /// **'High in saturated fat'**
  String get highInSatFat;

  /// No description provided for @highInSugar.
  ///
  /// In en, this message translates to:
  /// **'High in sugar'**
  String get highInSugar;

  /// No description provided for @historyBody.
  ///
  /// In en, this message translates to:
  /// **'Products you check will be listed here, so you can find them again.'**
  String get historyBody;

  /// No description provided for @historyComingSoonBody.
  ///
  /// In en, this message translates to:
  /// **'You\'ll see every product you\'ve checked here.'**
  String get historyComingSoonBody;

  /// No description provided for @historyComingSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Your history is coming soon'**
  String get historyComingSoonTitle;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet.'**
  String get historyEmpty;

  /// No description provided for @historyItemAmount.
  ///
  /// In en, this message translates to:
  /// **'{grams} g'**
  String historyItemAmount(String grams);

  /// No description provided for @historyLoggedTitle.
  ///
  /// In en, this message translates to:
  /// **'What was eaten'**
  String get historyLoggedTitle;

  /// No description provided for @historyMember.
  ///
  /// In en, this message translates to:
  /// **'Family member'**
  String get historyMember;

  /// No description provided for @historyNextDay.
  ///
  /// In en, this message translates to:
  /// **'Next day'**
  String get historyNextDay;

  /// No description provided for @historyPreviousDay.
  ///
  /// In en, this message translates to:
  /// **'Previous day'**
  String get historyPreviousDay;

  /// No description provided for @historyRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get historyRemove;

  /// No description provided for @historyRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this item from the log?'**
  String get historyRemoveConfirm;

  /// No description provided for @historyThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get historyThisWeek;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @historyToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get historyToday;

  /// No description provided for @homeAddMemberShort.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get homeAddMemberShort;

  /// No description provided for @homeCardsAllergyCheckAddCta.
  ///
  /// In en, this message translates to:
  /// **'Add allergies'**
  String get homeCardsAllergyCheckAddCta;

  /// No description provided for @homeCardsAllergyCheckMemberLine.
  ///
  /// In en, this message translates to:
  /// **'{name}: {allergens}'**
  String homeCardsAllergyCheckMemberLine(String allergens, String name);

  /// No description provided for @homeCardsAllergyCheckNone.
  ///
  /// In en, this message translates to:
  /// **'No allergies added yet.'**
  String get homeCardsAllergyCheckNone;

  /// No description provided for @homeCardsAllergyCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Allergy check'**
  String get homeCardsAllergyCheckTitle;

  /// No description provided for @homeCardsAllergyCheckUnknownNote.
  ///
  /// In en, this message translates to:
  /// **'Unknown means we couldn\'t check, so it is never marked safe.'**
  String get homeCardsAllergyCheckUnknownNote;

  /// No description provided for @homeCardsClaimsTipBody.
  ///
  /// In en, this message translates to:
  /// **'Sugar-free? We check claims against the label.'**
  String get homeCardsClaimsTipBody;

  /// No description provided for @homeCardsClaimsTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Claims on the pack'**
  String get homeCardsClaimsTipTitle;

  /// No description provided for @homeCardsCustomAlertsSetupBody.
  ///
  /// In en, this message translates to:
  /// **'Choose ingredients you want us to point out on labels.'**
  String get homeCardsCustomAlertsSetupBody;

  /// No description provided for @homeCardsCustomAlertsSetupCta.
  ///
  /// In en, this message translates to:
  /// **'Set up alerts'**
  String get homeCardsCustomAlertsSetupCta;

  /// No description provided for @homeCardsCustomAlertsSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Ingredient alerts'**
  String get homeCardsCustomAlertsSetupTitle;

  /// No description provided for @homeCardsFamilyStripAdd.
  ///
  /// In en, this message translates to:
  /// **'Add member'**
  String get homeCardsFamilyStripAdd;

  /// No description provided for @homeCardsFamilyStripTitle.
  ///
  /// In en, this message translates to:
  /// **'Your family'**
  String get homeCardsFamilyStripTitle;

  /// No description provided for @homeCardsNotCoveredBody.
  ///
  /// In en, this message translates to:
  /// **'Not covered yet: thyroid, cholesterol, kidney disease, pregnancy.'**
  String get homeCardsNotCoveredBody;

  /// No description provided for @homeCardsNotCoveredTitle.
  ///
  /// In en, this message translates to:
  /// **'Not covered yet'**
  String get homeCardsNotCoveredTitle;

  /// No description provided for @homeCardsProteinClaimsTipBody.
  ///
  /// In en, this message translates to:
  /// **'We check protein claims against the nutrition table.'**
  String get homeCardsProteinClaimsTipBody;

  /// No description provided for @homeCardsProteinClaimsTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Protein claims'**
  String get homeCardsProteinClaimsTipTitle;

  /// No description provided for @homeCardsProteinSwapsCta.
  ///
  /// In en, this message translates to:
  /// **'Find higher-protein options'**
  String get homeCardsProteinSwapsCta;

  /// No description provided for @homeCardsProteinSwapsTitle.
  ///
  /// In en, this message translates to:
  /// **'Higher-protein options'**
  String get homeCardsProteinSwapsTitle;

  /// No description provided for @homeCardsRecentScansTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent scans'**
  String get homeCardsRecentScansTitle;

  /// No description provided for @homeCardsTodayProteinTitle.
  ///
  /// In en, this message translates to:
  /// **'Today: protein'**
  String get homeCardsTodayProteinTitle;

  /// No description provided for @homeCardsTodaySugarSaltTitle.
  ///
  /// In en, this message translates to:
  /// **'Today: sugar and salt'**
  String get homeCardsTodaySugarSaltTitle;

  /// No description provided for @homeCardsTodayTargetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeCardsTodayTargetsTitle;

  /// No description provided for @homeCardsUnknownExplainerBody.
  ///
  /// In en, this message translates to:
  /// **'When a label is missing ingredients or is hard to read, we can\'t check it. We never show that as safe.'**
  String get homeCardsUnknownExplainerBody;

  /// No description provided for @homeCardsUnknownExplainerTitle.
  ///
  /// In en, this message translates to:
  /// **'Why \"unknown\" is not safe'**
  String get homeCardsUnknownExplainerTitle;

  /// No description provided for @homeCardsWeeklyFamilyBody.
  ///
  /// In en, this message translates to:
  /// **'{count} items logged for your family in the last 7 days'**
  String homeCardsWeeklyFamilyBody(String count);

  /// No description provided for @homeCardsWeeklyFamilyTitle.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get homeCardsWeeklyFamilyTitle;

  /// No description provided for @homeCheckingFor.
  ///
  /// In en, this message translates to:
  /// **'Checking for'**
  String get homeCheckingFor;

  /// No description provided for @homeFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus: {mode}'**
  String homeFocus(String mode);

  /// No description provided for @homeFocusChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get homeFocusChange;

  /// No description provided for @homeFocusChangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Change your focus'**
  String get homeFocusChangeLabel;

  /// No description provided for @homeHeroBody.
  ///
  /// In en, this message translates to:
  /// **'Check a pack for everyone in your family at once.'**
  String get homeHeroBody;

  /// No description provided for @homeHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Is this food right for us?'**
  String get homeHeroTitle;

  /// No description provided for @homeLabelBody.
  ///
  /// In en, this message translates to:
  /// **'No barcode, or a product we don\'t know yet? Photograph the label.'**
  String get homeLabelBody;

  /// No description provided for @homeLabelPhoto.
  ///
  /// In en, this message translates to:
  /// **'Label photo'**
  String get homeLabelPhoto;

  /// No description provided for @homeLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'Photograph a label'**
  String get homeLabelTitle;

  /// No description provided for @homeManualBody.
  ///
  /// In en, this message translates to:
  /// **'Type the nutrition facts from the pack yourself.'**
  String get homeManualBody;

  /// No description provided for @homeQuickAddMember.
  ///
  /// In en, this message translates to:
  /// **'Add family member'**
  String get homeQuickAddMember;

  /// No description provided for @homeQuickCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get homeQuickCompare;

  /// No description provided for @homeQuickLogFood.
  ///
  /// In en, this message translates to:
  /// **'Log food'**
  String get homeQuickLogFood;

  /// No description provided for @homeQuickLogWeight.
  ///
  /// In en, this message translates to:
  /// **'Log weight'**
  String get homeQuickLogWeight;

  /// No description provided for @homeQuickTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get homeQuickTitle;

  /// No description provided for @homeRecentEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Products you check will show up here.'**
  String get homeRecentEmptyBody;

  /// No description provided for @homeRecentEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No scans yet'**
  String get homeRecentEmptyTitle;

  /// No description provided for @homeRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent scans'**
  String get homeRecentTitle;

  /// No description provided for @homeScanBarcode.
  ///
  /// In en, this message translates to:
  /// **'Scan barcode'**
  String get homeScanBarcode;

  /// No description provided for @homeScanBody.
  ///
  /// In en, this message translates to:
  /// **'Use your camera, or type the number under the barcode.'**
  String get homeScanBody;

  /// No description provided for @homeScanCta.
  ///
  /// In en, this message translates to:
  /// **'Scan a product'**
  String get homeScanCta;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What would you like to check today?'**
  String get homeSubtitle;

  /// No description provided for @homeTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Good to know'**
  String get homeTipsTitle;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String homeWelcome(String name);

  /// No description provided for @homeWelcomeNoName.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get homeWelcomeNoName;

  /// No description provided for @imageQualityBlur.
  ///
  /// In en, this message translates to:
  /// **'The photo is blurred. Hold the phone steady and tap the label to focus.'**
  String get imageQualityBlur;

  /// No description provided for @imageQualityGlare.
  ///
  /// In en, this message translates to:
  /// **'The photo is washed out by light. Turn off the flash or tilt the pack away from the light.'**
  String get imageQualityGlare;

  /// No description provided for @imageQualityHintGeneric.
  ///
  /// In en, this message translates to:
  /// **'Take the photo in good light with the whole label in the frame.'**
  String get imageQualityHintGeneric;

  /// No description provided for @imageQualityTitle.
  ///
  /// In en, this message translates to:
  /// **'Please retake the photo'**
  String get imageQualityTitle;

  /// No description provided for @imageQualityTooSmall.
  ///
  /// In en, this message translates to:
  /// **'The photo is too small. Take it closer, with the label filling the frame.'**
  String get imageQualityTooSmall;

  /// No description provided for @labelCameraPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera access is off. Allow it in Settings to photograph the label, or choose a photo or enter the details manually.'**
  String get labelCameraPermissionDenied;

  /// No description provided for @labelChooseFile.
  ///
  /// In en, this message translates to:
  /// **'Choose a file'**
  String get labelChooseFile;

  /// No description provided for @labelDropHere.
  ///
  /// In en, this message translates to:
  /// **'Drop a photo here'**
  String get labelDropHere;

  /// No description provided for @labelEnterManually.
  ///
  /// In en, this message translates to:
  /// **'Enter the details manually'**
  String get labelEnterManually;

  /// No description provided for @labelReading.
  ///
  /// In en, this message translates to:
  /// **'Reading the label…'**
  String get labelReading;

  /// No description provided for @labelRetake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get labelRetake;

  /// No description provided for @labelTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get labelTakePhoto;

  /// No description provided for @labelTitle.
  ///
  /// In en, this message translates to:
  /// **'Photograph the label'**
  String get labelTitle;

  /// No description provided for @labelUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading the photo…'**
  String get labelUploading;

  /// No description provided for @landingClaimsAltOats.
  ///
  /// In en, this message translates to:
  /// **'A bowl of oats and almonds beside a plain cereal pack'**
  String get landingClaimsAltOats;

  /// No description provided for @landingClaimsAltSfBiscuit.
  ///
  /// In en, this message translates to:
  /// **'A stack of round biscuits beside a plain paper pack'**
  String get landingClaimsAltSfBiscuit;

  /// No description provided for @landingClaimsAltWheyPowder.
  ///
  /// In en, this message translates to:
  /// **'A woman in sportswear holds a plain pouch in her kitchen'**
  String get landingClaimsAltWheyPowder;

  /// No description provided for @landingClaimsBody.
  ///
  /// In en, this message translates to:
  /// **'We check front-of-pack claims against the nutrition table and FSSAI limits. Three of our example products:'**
  String get landingClaimsBody;

  /// No description provided for @landingClaimsOnFront.
  ///
  /// In en, this message translates to:
  /// **'On the front'**
  String get landingClaimsOnFront;

  /// No description provided for @landingClaimsTitle.
  ///
  /// In en, this message translates to:
  /// **'The front says “{claim}”. The label shows {value} g of sugar per 100 g.'**
  String landingClaimsTitle(String claim, String value);

  /// No description provided for @landingCtaBody.
  ///
  /// In en, this message translates to:
  /// **'On Android and the web, in English, हिंदी and मराठी.'**
  String get landingCtaBody;

  /// No description provided for @landingCtaPhotoAlt.
  ///
  /// In en, this message translates to:
  /// **'Someone checks a pack on their phone in a home kitchen in the evening'**
  String get landingCtaPhotoAlt;

  /// No description provided for @landingCtaTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your next snack before you buy it.'**
  String get landingCtaTitle;

  /// No description provided for @landingDemoBody.
  ///
  /// In en, this message translates to:
  /// **'Pick a product, then tap a person to see why they got that answer.'**
  String get landingDemoBody;

  /// No description provided for @landingDemoExampleNote.
  ///
  /// In en, this message translates to:
  /// **'Example products and example people, checked by SmartNutri\'s rules. These are not your results.'**
  String get landingDemoExampleNote;

  /// No description provided for @landingDemoHideWhy.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get landingDemoHideWhy;

  /// No description provided for @landingDemoHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe, or use the arrow keys'**
  String get landingDemoHint;

  /// No description provided for @landingDemoLive.
  ///
  /// In en, this message translates to:
  /// **'{product}. {summary}'**
  String landingDemoLive(String product, String summary);

  /// No description provided for @landingDemoLiveItem.
  ///
  /// In en, this message translates to:
  /// **'{person}: {status}'**
  String landingDemoLiveItem(String person, String status);

  /// No description provided for @landingDemoNext.
  ///
  /// In en, this message translates to:
  /// **'Next product'**
  String get landingDemoNext;

  /// No description provided for @landingDemoNoReasons.
  ///
  /// In en, this message translates to:
  /// **'No rule flagged anything for this person.'**
  String get landingDemoNoReasons;

  /// No description provided for @landingDemoOnFront.
  ///
  /// In en, this message translates to:
  /// **'On the front: {claim}'**
  String landingDemoOnFront(String claim);

  /// No description provided for @landingDemoPersonAlertChild.
  ///
  /// In en, this message translates to:
  /// **'Child, 9'**
  String get landingDemoPersonAlertChild;

  /// No description provided for @landingDemoPersonBpParent.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure'**
  String get landingDemoPersonBpParent;

  /// No description provided for @landingDemoPersonDetailAlertChild.
  ///
  /// In en, this message translates to:
  /// **'Child, 9, avoiding added sugar and sweeteners'**
  String get landingDemoPersonDetailAlertChild;

  /// No description provided for @landingDemoPersonDetailBpParent.
  ///
  /// In en, this message translates to:
  /// **'Parent, 70, with high blood pressure'**
  String get landingDemoPersonDetailBpParent;

  /// No description provided for @landingDemoPersonDetailDiabeticAdult.
  ///
  /// In en, this message translates to:
  /// **'Adult, 52, with diabetes'**
  String get landingDemoPersonDetailDiabeticAdult;

  /// No description provided for @landingDemoPersonDetailPeanutAllergic.
  ///
  /// In en, this message translates to:
  /// **'Adult with a peanut allergy'**
  String get landingDemoPersonDetailPeanutAllergic;

  /// No description provided for @landingDemoPersonDetailVeganAdult.
  ///
  /// In en, this message translates to:
  /// **'Adult who eats vegan'**
  String get landingDemoPersonDetailVeganAdult;

  /// No description provided for @landingDemoPersonDetailWeightLossAdult.
  ///
  /// In en, this message translates to:
  /// **'Adult who is losing weight'**
  String get landingDemoPersonDetailWeightLossAdult;

  /// No description provided for @landingDemoPersonDiabeticAdult.
  ///
  /// In en, this message translates to:
  /// **'Blood sugar'**
  String get landingDemoPersonDiabeticAdult;

  /// No description provided for @landingDemoPersonPeanutAllergic.
  ///
  /// In en, this message translates to:
  /// **'Peanut allergy'**
  String get landingDemoPersonPeanutAllergic;

  /// No description provided for @landingDemoPersonVeganAdult.
  ///
  /// In en, this message translates to:
  /// **'Vegan'**
  String get landingDemoPersonVeganAdult;

  /// No description provided for @landingDemoPersonWeightLossAdult.
  ///
  /// In en, this message translates to:
  /// **'Losing weight'**
  String get landingDemoPersonWeightLossAdult;

  /// No description provided for @landingDemoPhotoAltCola.
  ///
  /// In en, this message translates to:
  /// **'A glass of cola with ice'**
  String get landingDemoPhotoAltCola;

  /// No description provided for @landingDemoPhotoAltCurd.
  ///
  /// In en, this message translates to:
  /// **'A clay bowl of fresh curd with a spoon'**
  String get landingDemoPhotoAltCurd;

  /// No description provided for @landingDemoPhotoAltNamkeen.
  ///
  /// In en, this message translates to:
  /// **'A bowl of namkeen mixture with peanuts and curry leaves'**
  String get landingDemoPhotoAltNamkeen;

  /// No description provided for @landingDemoPhotoAltSfBiscuit.
  ///
  /// In en, this message translates to:
  /// **'Round biscuits on a plate beside a cup of tea'**
  String get landingDemoPhotoAltSfBiscuit;

  /// No description provided for @landingDemoPosition.
  ///
  /// In en, this message translates to:
  /// **'{current} of {total}'**
  String landingDemoPosition(String current, String total);

  /// No description provided for @landingDemoPrev.
  ///
  /// In en, this message translates to:
  /// **'Previous product'**
  String get landingDemoPrev;

  /// No description provided for @landingDemoProductCola.
  ///
  /// In en, this message translates to:
  /// **'Cola'**
  String get landingDemoProductCola;

  /// No description provided for @landingDemoProductCurd.
  ///
  /// In en, this message translates to:
  /// **'Curd (dahi)'**
  String get landingDemoProductCurd;

  /// No description provided for @landingDemoProductNamkeen.
  ///
  /// In en, this message translates to:
  /// **'Namkeen'**
  String get landingDemoProductNamkeen;

  /// No description provided for @landingDemoProductSfBiscuit.
  ///
  /// In en, this message translates to:
  /// **'Sugar-free biscuits'**
  String get landingDemoProductSfBiscuit;

  /// No description provided for @landingDemoShowWhy.
  ///
  /// In en, this message translates to:
  /// **'Why?'**
  String get landingDemoShowWhy;

  /// No description provided for @landingDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Try it yourself'**
  String get landingDemoTitle;

  /// No description provided for @landingGoalsAltAllergyDiet.
  ///
  /// In en, this message translates to:
  /// **'Hands hold a pack in front of a shop shelf'**
  String get landingGoalsAltAllergyDiet;

  /// No description provided for @landingGoalsAltEatBetter.
  ///
  /// In en, this message translates to:
  /// **'Packs of snacks on a shop shelf'**
  String get landingGoalsAltEatBetter;

  /// No description provided for @landingGoalsAltFamily.
  ///
  /// In en, this message translates to:
  /// **'A basket of fruit, vegetables, milk and groceries'**
  String get landingGoalsAltFamily;

  /// No description provided for @landingGoalsAltGym.
  ///
  /// In en, this message translates to:
  /// **'A tub of protein powder and a shaker on a gym bench'**
  String get landingGoalsAltGym;

  /// No description provided for @landingGoalsAltHealthCondition.
  ///
  /// In en, this message translates to:
  /// **'An older woman reads the label of a pack in her kitchen'**
  String get landingGoalsAltHealthCondition;

  /// No description provided for @landingGoalsAltWeightLoss.
  ///
  /// In en, this message translates to:
  /// **'A thali with roti, dal, curd and salad'**
  String get landingGoalsAltWeightLoss;

  /// No description provided for @landingGoalsBody.
  ///
  /// In en, this message translates to:
  /// **'Pick up to three when you sign up. The rules behind every answer are the same for everyone.'**
  String get landingGoalsBody;

  /// No description provided for @landingGoalsPanelAllergyDiet.
  ///
  /// In en, this message translates to:
  /// **'Flags allergens and checks vegetarian, vegan and Jain. If we can\'t read the ingredients, we say so, and in that case it\'s never OK.'**
  String get landingGoalsPanelAllergyDiet;

  /// No description provided for @landingGoalsPanelEatBetter.
  ///
  /// In en, this message translates to:
  /// **'Compare products and understand the label, line by line.'**
  String get landingGoalsPanelEatBetter;

  /// No description provided for @landingGoalsPanelFamily.
  ///
  /// In en, this message translates to:
  /// **'Add children, parents or grandparents. Each person gets their own answer for the same product.'**
  String get landingGoalsPanelFamily;

  /// No description provided for @landingGoalsPanelGym.
  ///
  /// In en, this message translates to:
  /// **'Protein per serving, per 100 g and per 100 kcal, with protein claims checked against the label.'**
  String get landingGoalsPanelGym;

  /// No description provided for @landingGoalsPanelHealthCondition.
  ///
  /// In en, this message translates to:
  /// **'Checks sugar, salt and fat for diabetes, prediabetes, PCOS or high blood pressure.'**
  String get landingGoalsPanelHealthCondition;

  /// No description provided for @landingGoalsPanelWeightLoss.
  ///
  /// In en, this message translates to:
  /// **'See calories, sugar and protein, and keep a food diary in katori and roti.'**
  String get landingGoalsPanelWeightLoss;

  /// No description provided for @landingGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Made for your goal, whatever it is.'**
  String get landingGoalsTitle;

  /// No description provided for @landingHeroAnswerNote.
  ///
  /// In en, this message translates to:
  /// **'Example product and example people, checked by the same rules as the app.'**
  String get landingHeroAnswerNote;

  /// No description provided for @landingHeroAnswerTitle.
  ///
  /// In en, this message translates to:
  /// **'One pack. Three answers.'**
  String get landingHeroAnswerTitle;

  /// No description provided for @landingHeroCanvasLabel.
  ///
  /// In en, this message translates to:
  /// **'A biscuit pack marked Sugar Free turns over to show its label, and SmartNutri highlights maltodextrin, palm oil and salt.'**
  String get landingHeroCanvasLabel;

  /// No description provided for @landingHeroCtaDemo.
  ///
  /// In en, this message translates to:
  /// **'Try an example'**
  String get landingHeroCtaDemo;

  /// No description provided for @landingHeroCtaStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get landingHeroCtaStart;

  /// No description provided for @landingHeroFoundMaltodextrin.
  ///
  /// In en, this message translates to:
  /// **'Maltodextrin'**
  String get landingHeroFoundMaltodextrin;

  /// No description provided for @landingHeroFoundMaltodextrinNote.
  ///
  /// In en, this message translates to:
  /// **'A sugar under another name'**
  String get landingHeroFoundMaltodextrinNote;

  /// No description provided for @landingHeroFoundPalm.
  ///
  /// In en, this message translates to:
  /// **'Palm oil'**
  String get landingHeroFoundPalm;

  /// No description provided for @landingHeroFoundPalmNote.
  ///
  /// In en, this message translates to:
  /// **'High in saturated fat: {value} g per 100 g'**
  String landingHeroFoundPalmNote(String value);

  /// No description provided for @landingHeroFoundSalt.
  ///
  /// In en, this message translates to:
  /// **'Salt'**
  String get landingHeroFoundSalt;

  /// No description provided for @landingHeroFoundSaltNote.
  ///
  /// In en, this message translates to:
  /// **'{value} g per 100 g'**
  String landingHeroFoundSaltNote(String value);

  /// No description provided for @landingHeroFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'What SmartNutri found on the label'**
  String get landingHeroFoundTitle;

  /// No description provided for @landingHeroGoalBpParent.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure'**
  String get landingHeroGoalBpParent;

  /// No description provided for @landingHeroGoalBuildMuscleAdult.
  ///
  /// In en, this message translates to:
  /// **'Building muscle'**
  String get landingHeroGoalBuildMuscleAdult;

  /// No description provided for @landingHeroGoalDiabeticAdult.
  ///
  /// In en, this message translates to:
  /// **'Blood sugar'**
  String get landingHeroGoalDiabeticAdult;

  /// No description provided for @landingHeroLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'Back of the pack'**
  String get landingHeroLabelTitle;

  /// No description provided for @landingHeroLead.
  ///
  /// In en, this message translates to:
  /// **'SmartNutri reads the label and checks it against your health, diet and allergies, and for the people you buy food for. In English, हिंदी and मराठी.'**
  String get landingHeroLead;

  /// No description provided for @landingHeroScrollHint.
  ///
  /// In en, this message translates to:
  /// **'Scroll'**
  String get landingHeroScrollHint;

  /// No description provided for @landingHeroStageAnswer.
  ///
  /// In en, this message translates to:
  /// **'Get your answer'**
  String get landingHeroStageAnswer;

  /// No description provided for @landingHeroStagePick.
  ///
  /// In en, this message translates to:
  /// **'Pick up the pack'**
  String get landingHeroStagePick;

  /// No description provided for @landingHeroStageScan.
  ///
  /// In en, this message translates to:
  /// **'Scan the label'**
  String get landingHeroStageScan;

  /// No description provided for @landingHeroStageTurn.
  ///
  /// In en, this message translates to:
  /// **'Turn it over'**
  String get landingHeroStageTurn;

  /// No description provided for @landingHeroStagesLabel.
  ///
  /// In en, this message translates to:
  /// **'What happens as you scroll'**
  String get landingHeroStagesLabel;

  /// No description provided for @landingHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan any packaged food. Know if it\'s right for you.'**
  String get landingHeroTitle;

  /// No description provided for @landingHowAltAnswer.
  ///
  /// In en, this message translates to:
  /// **'A man reads a pack in a shop aisle'**
  String get landingHowAltAnswer;

  /// No description provided for @landingHowAltCheck.
  ///
  /// In en, this message translates to:
  /// **'A woman checks label details on her phone at a table'**
  String get landingHowAltCheck;

  /// No description provided for @landingHowAltScan.
  ///
  /// In en, this message translates to:
  /// **'A hand holds a phone next to a pack on a shop shelf'**
  String get landingHowAltScan;

  /// No description provided for @landingHowStep1Body.
  ///
  /// In en, this message translates to:
  /// **'Point your phone at the pack, in the shop or at home. If we don\'t know the product yet, a photo of the label is enough.'**
  String get landingHowStep1Body;

  /// No description provided for @landingHowStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Scan the barcode, or photograph the label'**
  String get landingHowStep1Title;

  /// No description provided for @landingHowStep2Body.
  ///
  /// In en, this message translates to:
  /// **'You see the numbers we read from the label and confirm them. Nothing is saved until you do.'**
  String get landingHowStep2Body;

  /// No description provided for @landingHowStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Check what we read'**
  String get landingHowStep2Title;

  /// No description provided for @landingHowStep3Body.
  ///
  /// In en, this message translates to:
  /// **'{ok}, {caution}, {avoid} or {unknown}, for you and each person you add, with the reasons in plain words.'**
  String landingHowStep3Body(
    String avoid,
    String caution,
    String ok,
    String unknown,
  );

  /// No description provided for @landingHowStep3Title.
  ///
  /// In en, this message translates to:
  /// **'Get an answer for each person'**
  String get landingHowStep3Title;

  /// No description provided for @landingHowStepLabel.
  ///
  /// In en, this message translates to:
  /// **'Step {n}'**
  String landingHowStepLabel(String n);

  /// No description provided for @landingHowTitle.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get landingHowTitle;

  /// No description provided for @landingKitchenBackdropAlt.
  ///
  /// In en, this message translates to:
  /// **'A wooden kitchen counter in morning light'**
  String get landingKitchenBackdropAlt;

  /// No description provided for @landingKitchenBody.
  ///
  /// In en, this message translates to:
  /// **'Masala pouches, flour, snacks for the evening chai. SmartNutri reads the everyday packs in an Indian kitchen.'**
  String get landingKitchenBody;

  /// No description provided for @landingKitchenCredit.
  ///
  /// In en, this message translates to:
  /// **'NessBid packs shown with permission of Shree Babaji Foods. Pack artwork as published by the brand; not analysed by SmartNutri.'**
  String get landingKitchenCredit;

  /// No description provided for @landingKitchenListLabel.
  ///
  /// In en, this message translates to:
  /// **'Packs on a kitchen counter'**
  String get landingKitchenListLabel;

  /// No description provided for @landingKitchenPackAltBlackPepper.
  ///
  /// In en, this message translates to:
  /// **'NessBid Black Pepper Powder pack'**
  String get landingKitchenPackAltBlackPepper;

  /// No description provided for @landingKitchenPackAltCardamom.
  ///
  /// In en, this message translates to:
  /// **'NessBid Cardamom Powder pack'**
  String get landingKitchenPackAltCardamom;

  /// No description provided for @landingKitchenPackAltCinnamon.
  ///
  /// In en, this message translates to:
  /// **'NessBid Cinnamon Powder pack'**
  String get landingKitchenPackAltCinnamon;

  /// No description provided for @landingKitchenPackAltClove.
  ///
  /// In en, this message translates to:
  /// **'NessBid Clove Powder pack'**
  String get landingKitchenPackAltClove;

  /// No description provided for @landingKitchenPackAltCumin.
  ///
  /// In en, this message translates to:
  /// **'NessBid Cumin Powder pack'**
  String get landingKitchenPackAltCumin;

  /// No description provided for @landingKitchenPackAltDryGinger.
  ///
  /// In en, this message translates to:
  /// **'NessBid Dry Ginger Powder pack'**
  String get landingKitchenPackAltDryGinger;

  /// No description provided for @landingKitchenPackAltKashmiriChilli.
  ///
  /// In en, this message translates to:
  /// **'NessBid Kashmiri Red Chilli Powder pack'**
  String get landingKitchenPackAltKashmiriChilli;

  /// No description provided for @landingKitchenTitle.
  ///
  /// In en, this message translates to:
  /// **'Made for the packs in an Indian kitchen.'**
  String get landingKitchenTitle;

  /// No description provided for @landingMetaDescription.
  ///
  /// In en, this message translates to:
  /// **'Scan a packaged food and see whether it suits each member of your family, with the reasons. Information, not medical advice.'**
  String get landingMetaDescription;

  /// No description provided for @landingMetaTitle.
  ///
  /// In en, this message translates to:
  /// **'SmartNutri AI – is this packaged food right for your family?'**
  String get landingMetaTitle;

  /// No description provided for @landingNavDemo.
  ///
  /// In en, this message translates to:
  /// **'Try it'**
  String get landingNavDemo;

  /// No description provided for @landingNavGoals.
  ///
  /// In en, this message translates to:
  /// **'Your goal'**
  String get landingNavGoals;

  /// No description provided for @landingNavHow.
  ///
  /// In en, this message translates to:
  /// **'How it works'**
  String get landingNavHow;

  /// No description provided for @landingPortalWord.
  ///
  /// In en, this message translates to:
  /// **'Open.'**
  String get landingPortalWord;

  /// No description provided for @landingTrustAdviceBody.
  ///
  /// In en, this message translates to:
  /// **'SmartNutri helps you read labels. It doesn\'t diagnose or treat anything. Ask your doctor or dietitian about your diet.'**
  String get landingTrustAdviceBody;

  /// No description provided for @landingTrustAdviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Information, not medical advice'**
  String get landingTrustAdviceTitle;

  /// No description provided for @landingTrustBody.
  ///
  /// In en, this message translates to:
  /// **'Every answer comes from nutrition rules we publish (see How we score). AI only puts the reason into plain words. It can never change the answer.'**
  String get landingTrustBody;

  /// No description provided for @landingTrustIndiaBody.
  ///
  /// In en, this message translates to:
  /// **'We store your profiles and health data in Mumbai, India. AI models that see health details are processed in India, and we remove names before sending. Crash reports and analytics never receive health data.'**
  String get landingTrustIndiaBody;

  /// No description provided for @landingTrustIndiaTitle.
  ///
  /// In en, this message translates to:
  /// **'Your health data is stored in India'**
  String get landingTrustIndiaTitle;

  /// No description provided for @landingTrustRulesLink.
  ///
  /// In en, this message translates to:
  /// **'Read how we score'**
  String get landingTrustRulesLink;

  /// No description provided for @landingTrustTitle1.
  ///
  /// In en, this message translates to:
  /// **'Rules decide.'**
  String get landingTrustTitle1;

  /// No description provided for @landingTrustTitle2.
  ///
  /// In en, this message translates to:
  /// **'AI only explains.'**
  String get landingTrustTitle2;

  /// No description provided for @landingTrustUnknownBody.
  ///
  /// In en, this message translates to:
  /// **'If an allergy or diet check needs the ingredients and we can\'t read them clearly, the answer is “{unknown}”, never OK. An allergy never gets an OK on a guess.'**
  String landingTrustUnknownBody(String unknown);

  /// No description provided for @landingTrustUnknownTitle.
  ///
  /// In en, this message translates to:
  /// **'Unknown is not safe'**
  String get landingTrustUnknownTitle;

  /// No description provided for @languageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @languageHi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageHi;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @languageMr.
  ///
  /// In en, this message translates to:
  /// **'मराठी'**
  String get languageMr;

  /// No description provided for @legalDraftNotice.
  ///
  /// In en, this message translates to:
  /// **'Draft: this document is being reviewed by a lawyer before launch.'**
  String get legalDraftNotice;

  /// No description provided for @legalEnglishOnly.
  ///
  /// In en, this message translates to:
  /// **'This document is available in English only for now.'**
  String get legalEnglishOnly;

  /// No description provided for @legalPrivacyDescription.
  ///
  /// In en, this message translates to:
  /// **'How SmartNutri AI collects, uses and protects your family\'s data under India\'s DPDP Act, 2023.'**
  String get legalPrivacyDescription;

  /// No description provided for @legalPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy notice'**
  String get legalPrivacyTitle;

  /// No description provided for @legalTermsDescription.
  ///
  /// In en, this message translates to:
  /// **'The terms for using SmartNutri AI. Information, not medical advice.'**
  String get legalTermsDescription;

  /// No description provided for @legalTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms of use'**
  String get legalTermsTitle;

  /// No description provided for @legalVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String legalVersion(String version);

  /// No description provided for @mealsLogAmountGrams.
  ///
  /// In en, this message translates to:
  /// **'Amount in grams'**
  String get mealsLogAmountGrams;

  /// No description provided for @mealsLogAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount more than 0 and up to {max}.'**
  String mealsLogAmountInvalid(String max);

  /// No description provided for @mealsLogAmountServings.
  ///
  /// In en, this message translates to:
  /// **'Number of servings'**
  String get mealsLogAmountServings;

  /// No description provided for @mealsLogCta.
  ///
  /// In en, this message translates to:
  /// **'I ate this'**
  String get mealsLogCta;

  /// No description provided for @mealsLogCtaFor.
  ///
  /// In en, this message translates to:
  /// **'I ate this, {name}'**
  String mealsLogCtaFor(String name);

  /// No description provided for @mealsLogEatenAt.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get mealsLogEatenAt;

  /// No description provided for @mealsLogGrams.
  ///
  /// In en, this message translates to:
  /// **'Grams'**
  String get mealsLogGrams;

  /// No description provided for @mealsLogMember.
  ///
  /// In en, this message translates to:
  /// **'Who ate it?'**
  String get mealsLogMember;

  /// No description provided for @mealsLogNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get mealsLogNow;

  /// No description provided for @mealsLogPortion.
  ///
  /// In en, this message translates to:
  /// **'How much was eaten?'**
  String get mealsLogPortion;

  /// No description provided for @mealsLogSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get mealsLogSave;

  /// No description provided for @mealsLogSaved.
  ///
  /// In en, this message translates to:
  /// **'Logged for {who}'**
  String mealsLogSaved(String who);

  /// No description provided for @mealsLogSavedYou.
  ///
  /// In en, this message translates to:
  /// **'Logged for you'**
  String get mealsLogSavedYou;

  /// No description provided for @mealsLogServingSize.
  ///
  /// In en, this message translates to:
  /// **'1 serving = {grams} g'**
  String mealsLogServingSize(String grams);

  /// No description provided for @mealsLogServings.
  ///
  /// In en, this message translates to:
  /// **'Servings'**
  String get mealsLogServings;

  /// No description provided for @mealsLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Log what was eaten'**
  String get mealsLogTitle;

  /// No description provided for @mealsLogUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get mealsLogUndo;

  /// No description provided for @mealsLogUndone.
  ///
  /// In en, this message translates to:
  /// **'Removed from the log'**
  String get mealsLogUndone;

  /// No description provided for @mealsOnlineOnly.
  ///
  /// In en, this message translates to:
  /// **'On the web, logging needs an internet connection. Items are not saved offline.'**
  String get mealsOnlineOnly;

  /// No description provided for @mealsQueuedOffline.
  ///
  /// In en, this message translates to:
  /// **'Saved on this phone. It will be added to the log when you are back online.'**
  String get mealsQueuedOffline;

  /// No description provided for @mealsSyncFailed.
  ///
  /// In en, this message translates to:
  /// **'Some items could not be added to the log. Please log them again.'**
  String get mealsSyncFailed;

  /// No description provided for @mealsSyncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing logged items…'**
  String get mealsSyncing;

  /// No description provided for @membersAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a family member'**
  String get membersAdd;

  /// No description provided for @membersAllergyChip.
  ///
  /// In en, this message translates to:
  /// **'{allergen} allergy'**
  String membersAllergyChip(String allergen);

  /// No description provided for @membersBorn.
  ///
  /// In en, this message translates to:
  /// **'Born {year}'**
  String membersBorn(String year);

  /// No description provided for @membersConsentWithdrawnNotice.
  ///
  /// In en, this message translates to:
  /// **'Health data consent is off. Saved allergies and conditions are still used to check products, but new ones can\'t be saved until you agree again.'**
  String get membersConsentWithdrawnNotice;

  /// No description provided for @membersEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get membersEdit;

  /// No description provided for @membersFormAllergenAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get membersFormAllergenAdd;

  /// No description provided for @membersFormAllergenInvalid.
  ///
  /// In en, this message translates to:
  /// **'An allergy must be 2 to 40 characters.'**
  String get membersFormAllergenInvalid;

  /// No description provided for @membersFormAllergenLength.
  ///
  /// In en, this message translates to:
  /// **'Type 2 to 40 characters.'**
  String get membersFormAllergenLength;

  /// No description provided for @membersFormAllergenLimit.
  ///
  /// In en, this message translates to:
  /// **'You can add up to 20 allergies.'**
  String get membersFormAllergenLimit;

  /// No description provided for @membersFormAllergenOther.
  ///
  /// In en, this message translates to:
  /// **'Other allergy'**
  String get membersFormAllergenOther;

  /// No description provided for @membersFormAllergens.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get membersFormAllergens;

  /// No description provided for @membersFormAllergensHelp.
  ///
  /// In en, this message translates to:
  /// **'Pick from the list, or type your own.'**
  String get membersFormAllergensHelp;

  /// No description provided for @membersFormBirthYear.
  ///
  /// In en, this message translates to:
  /// **'Year of birth'**
  String get membersFormBirthYear;

  /// No description provided for @membersFormBirthYearHelp.
  ///
  /// In en, this message translates to:
  /// **'Used for the checks for children and babies under 2.'**
  String get membersFormBirthYearHelp;

  /// No description provided for @membersFormBirthYearInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a year from 1900 to {year}.'**
  String membersFormBirthYearInvalid(String year);

  /// No description provided for @membersFormCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get membersFormCancel;

  /// No description provided for @membersFormClearAllergiesConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove every allergy for {name}? Products with these allergens will no longer be flagged for them.'**
  String membersFormClearAllergiesConfirm(String name);

  /// No description provided for @membersFormConditions.
  ///
  /// In en, this message translates to:
  /// **'Health conditions'**
  String get membersFormConditions;

  /// No description provided for @membersFormCustomAlerts.
  ///
  /// In en, this message translates to:
  /// **'Ingredient alerts'**
  String get membersFormCustomAlerts;

  /// No description provided for @membersFormCustomAlertsHelp.
  ///
  /// In en, this message translates to:
  /// **'We point these out when we find them on the label.'**
  String get membersFormCustomAlertsHelp;

  /// No description provided for @membersFormDiet.
  ///
  /// In en, this message translates to:
  /// **'Diet'**
  String get membersFormDiet;

  /// No description provided for @membersFormGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal (optional)'**
  String get membersFormGoal;

  /// No description provided for @membersFormHealthFieldsNote.
  ///
  /// In en, this message translates to:
  /// **'Allergies, health conditions, goal, height and weight are saved only with your consent to health data processing.'**
  String get membersFormHealthFieldsNote;

  /// No description provided for @membersFormHeightCm.
  ///
  /// In en, this message translates to:
  /// **'Height (cm, optional)'**
  String get membersFormHeightCm;

  /// No description provided for @membersFormHeightInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a height between 30 and 250 cm, or leave it blank.'**
  String get membersFormHeightInvalid;

  /// No description provided for @membersFormName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get membersFormName;

  /// No description provided for @membersFormNameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a name of up to 40 characters.'**
  String get membersFormNameInvalid;

  /// No description provided for @membersFormNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name.'**
  String get membersFormNameRequired;

  /// No description provided for @membersFormNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get membersFormNotSet;

  /// No description provided for @membersFormNumberRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from {min} to {max}.'**
  String membersFormNumberRange(String max, String min);

  /// No description provided for @membersFormRelation.
  ///
  /// In en, this message translates to:
  /// **'Relation'**
  String get membersFormRelation;

  /// No description provided for @membersFormRelationRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a relation.'**
  String get membersFormRelationRequired;

  /// No description provided for @membersFormRemoveAllergy.
  ///
  /// In en, this message translates to:
  /// **'Remove {allergen}'**
  String membersFormRemoveAllergy(String allergen);

  /// No description provided for @membersFormRemoveAllergyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {allergen} from the allergies for {name}? Products with it will no longer be flagged for them.'**
  String membersFormRemoveAllergyConfirm(String allergen, String name);

  /// No description provided for @membersFormSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get membersFormSave;

  /// No description provided for @membersFormSectionAbout.
  ///
  /// In en, this message translates to:
  /// **'About them'**
  String get membersFormSectionAbout;

  /// No description provided for @membersFormSectionGoalBody.
  ///
  /// In en, this message translates to:
  /// **'Goal and body'**
  String get membersFormSectionGoalBody;

  /// No description provided for @membersFormSectionHealth.
  ///
  /// In en, this message translates to:
  /// **'Health and allergies'**
  String get membersFormSectionHealth;

  /// No description provided for @membersFormSex.
  ///
  /// In en, this message translates to:
  /// **'Sex (optional)'**
  String get membersFormSex;

  /// No description provided for @membersFormWeightInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a weight between 2 and 300 kg, or leave it blank.'**
  String get membersFormWeightInvalid;

  /// No description provided for @membersFormWeightKg.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg, optional)'**
  String get membersFormWeightKg;

  /// No description provided for @membersGoalBuildMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get membersGoalBuildMuscle;

  /// No description provided for @membersGoalBuildMuscleAdultsOnly.
  ///
  /// In en, this message translates to:
  /// **'Build muscle is a goal for adults (18 and over). Pick another goal for this member.'**
  String get membersGoalBuildMuscleAdultsOnly;

  /// No description provided for @membersGoalHealthyEating.
  ///
  /// In en, this message translates to:
  /// **'Eat better'**
  String get membersGoalHealthyEating;

  /// No description provided for @membersGoalWeightGain.
  ///
  /// In en, this message translates to:
  /// **'Gain weight'**
  String get membersGoalWeightGain;

  /// No description provided for @membersGoalWeightLoss.
  ///
  /// In en, this message translates to:
  /// **'Lose weight'**
  String get membersGoalWeightLoss;

  /// No description provided for @membersIncompleteBirthYear.
  ///
  /// In en, this message translates to:
  /// **'Add a year of birth to complete this profile'**
  String get membersIncompleteBirthYear;

  /// No description provided for @membersLimitReached.
  ///
  /// In en, this message translates to:
  /// **'You have 10 family members, the most you can add.'**
  String get membersLimitReached;

  /// No description provided for @membersRelationChild.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get membersRelationChild;

  /// No description provided for @membersRelationOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get membersRelationOther;

  /// No description provided for @membersRelationParent.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get membersRelationParent;

  /// No description provided for @membersRelationSelf.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get membersRelationSelf;

  /// No description provided for @membersRelationSpouse.
  ///
  /// In en, this message translates to:
  /// **'Spouse'**
  String get membersRelationSpouse;

  /// No description provided for @membersRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get membersRemove;

  /// No description provided for @membersRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from your family?'**
  String membersRemoveConfirm(String name);

  /// No description provided for @membersSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get membersSaved;

  /// No description provided for @membersSexFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get membersSexFemale;

  /// No description provided for @membersSexMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get membersSexMale;

  /// No description provided for @membersSexOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get membersSexOther;

  /// No description provided for @membersTitle.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get membersTitle;

  /// No description provided for @membersYouBadge.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get membersYouBadge;

  /// No description provided for @methodologyBasedOn.
  ///
  /// In en, this message translates to:
  /// **'Based on:'**
  String get methodologyBasedOn;

  /// No description provided for @methodologyFoodDataBody.
  ///
  /// In en, this message translates to:
  /// **'Packaged-food values come from the label. Generic foods come from USDA FoodData Central (U.S. Department of Agriculture, Agricultural Research Service. FoodData Central. fdc.nal.usda.gov), which is in the public domain. Katori sizes follow the ICMR-NIN Dietary Guidelines for Indians 2024 (Annexure I). Some cup-based conversions are derived from USDA cup weights and are marked approximate. Glass and other values are our own reference set, pending dietitian review. Where a value is not known, we leave it unknown and never guess. Indian dishes are calculated by SmartNutri from their ingredients and are pending dietitian review. Information, not medical advice.'**
  String get methodologyFoodDataBody;

  /// No description provided for @methodologyFoodDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Food data and household measures'**
  String get methodologyFoodDataTitle;

  /// No description provided for @methodologyIntro.
  ///
  /// In en, this message translates to:
  /// **'SmartNutri checks each packaged food against its label and each family member\'s profile using fixed rules. An AI only explains the result; it never decides it. This is information, not medical advice.'**
  String get methodologyIntro;

  /// No description provided for @methodologyMetaDescription.
  ///
  /// In en, this message translates to:
  /// **'How SmartNutri checks packaged food for each family member: the fixed rules, their thresholds and sources. Information, not medical advice.'**
  String get methodologyMetaDescription;

  /// No description provided for @methodologyPendingReview.
  ///
  /// In en, this message translates to:
  /// **'These thresholds are working values, pending review by a clinician.'**
  String get methodologyPendingReview;

  /// No description provided for @methodologyRuleAddedSugar.
  ///
  /// In en, this message translates to:
  /// **'Added sugar'**
  String get methodologyRuleAddedSugar;

  /// No description provided for @methodologyRuleAdult.
  ///
  /// In en, this message translates to:
  /// **'Adult'**
  String get methodologyRuleAdult;

  /// No description provided for @methodologyRuleAgeFrom.
  ///
  /// In en, this message translates to:
  /// **'From age {n}'**
  String methodologyRuleAgeFrom(String n);

  /// No description provided for @methodologyRuleAnimalOther.
  ///
  /// In en, this message translates to:
  /// **'Other animal products'**
  String get methodologyRuleAnimalOther;

  /// No description provided for @methodologyRuleAppliesTo.
  ///
  /// In en, this message translates to:
  /// **'Applies to'**
  String get methodologyRuleAppliesTo;

  /// No description provided for @methodologyRuleArtificialSweetener.
  ///
  /// In en, this message translates to:
  /// **'Artificial sweeteners'**
  String get methodologyRuleArtificialSweetener;

  /// No description provided for @methodologyRuleAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get methodologyRuleAverage;

  /// No description provided for @methodologyRuleAvoidPctOfLimit.
  ///
  /// In en, this message translates to:
  /// **'Avoid above, % of daily limit'**
  String get methodologyRuleAvoidPctOfLimit;

  /// No description provided for @methodologyRuleAvoidSaltG.
  ///
  /// In en, this message translates to:
  /// **'Avoid above, salt (g)'**
  String get methodologyRuleAvoidSaltG;

  /// No description provided for @methodologyRuleAvoidSugarsG.
  ///
  /// In en, this message translates to:
  /// **'Avoid above, sugars (g)'**
  String get methodologyRuleAvoidSugarsG;

  /// No description provided for @methodologyRuleBeverage.
  ///
  /// In en, this message translates to:
  /// **'Beverages'**
  String get methodologyRuleBeverage;

  /// No description provided for @methodologyRuleCarbs.
  ///
  /// In en, this message translates to:
  /// **'Carbohydrate'**
  String get methodologyRuleCarbs;

  /// No description provided for @methodologyRuleCardioHighIn.
  ///
  /// In en, this message translates to:
  /// **'Also flagged when high in'**
  String get methodologyRuleCardioHighIn;

  /// No description provided for @methodologyRuleCautionCarbsPerServingG.
  ///
  /// In en, this message translates to:
  /// **'Caution above, carbohydrate per serving (g)'**
  String get methodologyRuleCautionCarbsPerServingG;

  /// No description provided for @methodologyRuleCautionEnergyKcal.
  ///
  /// In en, this message translates to:
  /// **'Caution above, energy (kcal)'**
  String get methodologyRuleCautionEnergyKcal;

  /// No description provided for @methodologyRuleCautionNutriscore.
  ///
  /// In en, this message translates to:
  /// **'Caution at Nutri-Score grades'**
  String get methodologyRuleCautionNutriscore;

  /// No description provided for @methodologyRuleCautionPctOfLimit.
  ///
  /// In en, this message translates to:
  /// **'Caution above, % of daily limit'**
  String get methodologyRuleCautionPctOfLimit;

  /// No description provided for @methodologyRuleCautionSaltG.
  ///
  /// In en, this message translates to:
  /// **'Caution above, salt (g)'**
  String get methodologyRuleCautionSaltG;

  /// No description provided for @methodologyRuleCautionSugarsG.
  ///
  /// In en, this message translates to:
  /// **'Caution above, sugars (g)'**
  String get methodologyRuleCautionSugarsG;

  /// No description provided for @methodologyRuleChildMaxAge.
  ///
  /// In en, this message translates to:
  /// **'Child, under age'**
  String get methodologyRuleChildMaxAge;

  /// No description provided for @methodologyRuleChildSaltGByMinAge.
  ///
  /// In en, this message translates to:
  /// **'Child salt limit by age (g)'**
  String get methodologyRuleChildSaltGByMinAge;

  /// No description provided for @methodologyRuleChildStatus.
  ///
  /// In en, this message translates to:
  /// **'Status for children'**
  String get methodologyRuleChildStatus;

  /// No description provided for @methodologyRuleChildSugarGByMinAge.
  ///
  /// In en, this message translates to:
  /// **'Child sugar limit by age (g)'**
  String get methodologyRuleChildSugarGByMinAge;

  /// No description provided for @methodologyRuleContains.
  ///
  /// In en, this message translates to:
  /// **'Contains'**
  String get methodologyRuleContains;

  /// No description provided for @methodologyRuleDairy.
  ///
  /// In en, this message translates to:
  /// **'Dairy'**
  String get methodologyRuleDairy;

  /// No description provided for @methodologyRuleDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get methodologyRuleDefault;

  /// No description provided for @methodologyRuleDrink.
  ///
  /// In en, this message translates to:
  /// **'Drink'**
  String get methodologyRuleDrink;

  /// No description provided for @methodologyRuleEnergy.
  ///
  /// In en, this message translates to:
  /// **'Energy'**
  String get methodologyRuleEnergy;

  /// No description provided for @methodologyRuleExclude.
  ///
  /// In en, this message translates to:
  /// **'Not counted'**
  String get methodologyRuleExclude;

  /// No description provided for @methodologyRuleFat.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get methodologyRuleFat;

  /// No description provided for @methodologyRuleFatG.
  ///
  /// In en, this message translates to:
  /// **'Fat (g)'**
  String get methodologyRuleFatG;

  /// No description provided for @methodologyRuleFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get methodologyRuleFemale;

  /// No description provided for @methodologyRuleFood.
  ///
  /// In en, this message translates to:
  /// **'Food'**
  String get methodologyRuleFood;

  /// No description provided for @methodologyRuleFreeSugarDailyLimitG.
  ///
  /// In en, this message translates to:
  /// **'Daily free-sugar limit by age (g)'**
  String get methodologyRuleFreeSugarDailyLimitG;

  /// No description provided for @methodologyRuleGoodProteinGPer100kcal.
  ///
  /// In en, this message translates to:
  /// **'Good protein, g per 100 kcal'**
  String get methodologyRuleGoodProteinGPer100kcal;

  /// No description provided for @methodologyRuleGrade.
  ///
  /// In en, this message translates to:
  /// **'Grade'**
  String get methodologyRuleGrade;

  /// No description provided for @methodologyRuleHighProteinMinEnergyPct.
  ///
  /// In en, this message translates to:
  /// **'High protein, at least % of energy'**
  String get methodologyRuleHighProteinMinEnergyPct;

  /// No description provided for @methodologyRuleInfant.
  ///
  /// In en, this message translates to:
  /// **'Infant'**
  String get methodologyRuleInfant;

  /// No description provided for @methodologyRuleInfantMaxAge.
  ///
  /// In en, this message translates to:
  /// **'Infant, under age'**
  String get methodologyRuleInfantMaxAge;

  /// No description provided for @methodologyRuleInfantStatus.
  ///
  /// In en, this message translates to:
  /// **'Status for infants'**
  String get methodologyRuleInfantStatus;

  /// No description provided for @methodologyRuleJainExclusions.
  ///
  /// In en, this message translates to:
  /// **'Jain exclusions'**
  String get methodologyRuleJainExclusions;

  /// No description provided for @methodologyRuleLight.
  ///
  /// In en, this message translates to:
  /// **'Light activity'**
  String get methodologyRuleLight;

  /// No description provided for @methodologyRuleLowFatMaxG.
  ///
  /// In en, this message translates to:
  /// **'Low fat, up to (g)'**
  String get methodologyRuleLowFatMaxG;

  /// No description provided for @methodologyRuleLowSodiumMaxMg.
  ///
  /// In en, this message translates to:
  /// **'Low sodium, up to (mg)'**
  String get methodologyRuleLowSodiumMaxMg;

  /// No description provided for @methodologyRuleLowSugarMaxG.
  ///
  /// In en, this message translates to:
  /// **'Low sugar, up to (g)'**
  String get methodologyRuleLowSugarMaxG;

  /// No description provided for @methodologyRuleMaida.
  ///
  /// In en, this message translates to:
  /// **'Maida (refined flour)'**
  String get methodologyRuleMaida;

  /// No description provided for @methodologyRuleMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get methodologyRuleMale;

  /// No description provided for @methodologyRuleMax.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get methodologyRuleMax;

  /// No description provided for @methodologyRuleMaxAge.
  ///
  /// In en, this message translates to:
  /// **'Under age'**
  String get methodologyRuleMaxAge;

  /// No description provided for @methodologyRuleMaxPoints.
  ///
  /// In en, this message translates to:
  /// **'Maximum points'**
  String get methodologyRuleMaxPoints;

  /// No description provided for @methodologyRuleMin.
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get methodologyRuleMin;

  /// No description provided for @methodologyRuleMinors.
  ///
  /// In en, this message translates to:
  /// **'Under 18'**
  String get methodologyRuleMinors;

  /// No description provided for @methodologyRuleModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate activity'**
  String get methodologyRuleModerate;

  /// No description provided for @methodologyRuleMsg.
  ///
  /// In en, this message translates to:
  /// **'MSG'**
  String get methodologyRuleMsg;

  /// No description provided for @methodologyRuleNearPct.
  ///
  /// In en, this message translates to:
  /// **'Near the limit, %'**
  String get methodologyRuleNearPct;

  /// No description provided for @methodologyRuleOtherProteinTerms.
  ///
  /// In en, this message translates to:
  /// **'Other protein names'**
  String get methodologyRuleOtherProteinTerms;

  /// No description provided for @methodologyRulePalmOil.
  ///
  /// In en, this message translates to:
  /// **'Palm oil'**
  String get methodologyRulePalmOil;

  /// No description provided for @methodologyRulePossible.
  ///
  /// In en, this message translates to:
  /// **'May contain'**
  String get methodologyRulePossible;

  /// No description provided for @methodologyRuleProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get methodologyRuleProtein;

  /// No description provided for @methodologyRuleProteinAmountShortfallPct.
  ///
  /// In en, this message translates to:
  /// **'Protein claim shortfall allowed (%)'**
  String get methodologyRuleProteinAmountShortfallPct;

  /// No description provided for @methodologyRuleProteinMinAge.
  ///
  /// In en, this message translates to:
  /// **'Protein guide from age'**
  String get methodologyRuleProteinMinAge;

  /// No description provided for @methodologyRuleRefinedSugarTerms.
  ///
  /// In en, this message translates to:
  /// **'Refined sugar names'**
  String get methodologyRuleRefinedSugarTerms;

  /// No description provided for @methodologyRuleRounding.
  ///
  /// In en, this message translates to:
  /// **'Rounding'**
  String get methodologyRuleRounding;

  /// No description provided for @methodologyRuleSaltG.
  ///
  /// In en, this message translates to:
  /// **'Salt (g)'**
  String get methodologyRuleSaltG;

  /// No description provided for @methodologyRuleSatFatG.
  ///
  /// In en, this message translates to:
  /// **'Saturated fat (g)'**
  String get methodologyRuleSatFatG;

  /// No description provided for @methodologyRuleSedentary.
  ///
  /// In en, this message translates to:
  /// **'Mostly sitting'**
  String get methodologyRuleSedentary;

  /// No description provided for @methodologyRuleSourceOfProteinMinEnergyPct.
  ///
  /// In en, this message translates to:
  /// **'Source of protein, at least % of energy'**
  String get methodologyRuleSourceOfProteinMinEnergyPct;

  /// No description provided for @methodologyRuleSugarFreeMaxG.
  ///
  /// In en, this message translates to:
  /// **'Sugar free, up to (g)'**
  String get methodologyRuleSugarFreeMaxG;

  /// No description provided for @methodologyRuleSugarG.
  ///
  /// In en, this message translates to:
  /// **'Sugar (g)'**
  String get methodologyRuleSugarG;

  /// No description provided for @methodologyRuleSugarsG.
  ///
  /// In en, this message translates to:
  /// **'Sugars (g)'**
  String get methodologyRuleSugarsG;

  /// No description provided for @methodologyRuleSuspectMinProteinG.
  ///
  /// In en, this message translates to:
  /// **'Protein per 100 g that suggests a supplement'**
  String get methodologyRuleSuspectMinProteinG;

  /// No description provided for @methodologyRuleSuspectProteinWords.
  ///
  /// In en, this message translates to:
  /// **'Protein words'**
  String get methodologyRuleSuspectProteinWords;

  /// No description provided for @methodologyRuleSuspectTerms.
  ///
  /// In en, this message translates to:
  /// **'Supplement words'**
  String get methodologyRuleSuspectTerms;

  /// No description provided for @methodologyRuleSuspectWholeFoodCategories.
  ///
  /// In en, this message translates to:
  /// **'Whole-food categories'**
  String get methodologyRuleSuspectWholeFoodCategories;

  /// No description provided for @methodologyRuleSuspectWholeFoodTerms.
  ///
  /// In en, this message translates to:
  /// **'Whole-food words'**
  String get methodologyRuleSuspectWholeFoodTerms;

  /// No description provided for @methodologyRuleTerms.
  ///
  /// In en, this message translates to:
  /// **'Ingredient names'**
  String get methodologyRuleTerms;

  /// No description provided for @methodologyRuleUnrefinedSugarExcludes.
  ///
  /// In en, this message translates to:
  /// **'Not counted as refined sugar'**
  String get methodologyRuleUnrefinedSugarExcludes;

  /// No description provided for @methodologyRuleVery.
  ///
  /// In en, this message translates to:
  /// **'Very active'**
  String get methodologyRuleVery;

  /// No description provided for @methodologyRuleWeeks.
  ///
  /// In en, this message translates to:
  /// **'Weeks'**
  String get methodologyRuleWeeks;

  /// No description provided for @methodologyRuleWheyTerms.
  ///
  /// In en, this message translates to:
  /// **'Whey names'**
  String get methodologyRuleWheyTerms;

  /// No description provided for @methodologySectionAllergensDescription.
  ///
  /// In en, this message translates to:
  /// **'We look for each allergen\'s ingredient names and for the pack\'s allergen statements. If the ingredients can\'t be read, we say the label is unclear, never OK.'**
  String get methodologySectionAllergensDescription;

  /// No description provided for @methodologySectionAllergensTitle.
  ///
  /// In en, this message translates to:
  /// **'Allergens'**
  String get methodologySectionAllergensTitle;

  /// No description provided for @methodologySectionBloodSugarDescription.
  ///
  /// In en, this message translates to:
  /// **'For members managing blood sugar (diabetes, prediabetes or PCOS), we flag products with a lot of sugar, or a lot of carbohydrate per serving, and high salt or saturated fat.'**
  String get methodologySectionBloodSugarDescription;

  /// No description provided for @methodologySectionBloodSugarTitle.
  ///
  /// In en, this message translates to:
  /// **'Blood sugar'**
  String get methodologySectionBloodSugarTitle;

  /// No description provided for @methodologySectionBuildMuscleDescription.
  ///
  /// In en, this message translates to:
  /// **'For adult members (18 and over) who want to build muscle, we note products with good protein for their calories. This goal never adds a caution or an avoid, and it can\'t be set for members under 18. In the food log, adults with a weight see a daily protein guide based on body weight. If you have kidney disease, ask your doctor before eating more protein.'**
  String get methodologySectionBuildMuscleDescription;

  /// No description provided for @methodologySectionBuildMuscleTitle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get methodologySectionBuildMuscleTitle;

  /// No description provided for @methodologySectionChildDescription.
  ///
  /// In en, this message translates to:
  /// **'For children, we compare the sugar in 100 g or one serving with a daily sugar limit for their age.'**
  String get methodologySectionChildDescription;

  /// No description provided for @methodologySectionChildTitle.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get methodologySectionChildTitle;

  /// No description provided for @methodologySectionClaimsDescription.
  ///
  /// In en, this message translates to:
  /// **'We check claims such as \"sugar free\" or \"high protein\" against the label values and the FSSAI limits.'**
  String get methodologySectionClaimsDescription;

  /// No description provided for @methodologySectionClaimsTitle.
  ///
  /// In en, this message translates to:
  /// **'Front-of-pack claims'**
  String get methodologySectionClaimsTitle;

  /// No description provided for @methodologySectionCustomAlertsDescription.
  ///
  /// In en, this message translates to:
  /// **'Ingredients a member asked to be told about, such as palm oil or maida. These are preferences, so there is no source to cite.'**
  String get methodologySectionCustomAlertsDescription;

  /// No description provided for @methodologySectionCustomAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your ingredient alerts'**
  String get methodologySectionCustomAlertsTitle;

  /// No description provided for @methodologySectionDailyLimitsDescription.
  ///
  /// In en, this message translates to:
  /// **'In the food log, we add up the sugar and salt logged for each member in a day and compare the totals with a daily limit for their age. Protein is shown as progress towards a daily target. Labels give total sugar, not only added sugar, so this can warn more than needed.'**
  String get methodologySectionDailyLimitsDescription;

  /// No description provided for @methodologySectionDailyLimitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily limits'**
  String get methodologySectionDailyLimitsTitle;

  /// No description provided for @methodologySectionDietDescription.
  ///
  /// In en, this message translates to:
  /// **'We look for ingredients that don\'t fit a member\'s diet (vegetarian, eggetarian, vegan or Jain) and check the green or brown mark on the pack.'**
  String get methodologySectionDietDescription;

  /// No description provided for @methodologySectionDietTitle.
  ///
  /// In en, this message translates to:
  /// **'Diet'**
  String get methodologySectionDietTitle;

  /// No description provided for @methodologySectionEnergyTargetsDescription.
  ///
  /// In en, this message translates to:
  /// **'Your daily guide is an estimate. We start from the Mifflin-St Jeor equation using age, sex, height and weight, multiply by an activity level, adjust gently for the chosen goal, and set protein, fat and carbs from the result. Safe minimums and pace limits always apply. Every value is pending clinician review. Information, not medical advice.'**
  String get methodologySectionEnergyTargetsDescription;

  /// No description provided for @methodologySectionEnergyTargetsTitle.
  ///
  /// In en, this message translates to:
  /// **'How we set daily guides'**
  String get methodologySectionEnergyTargetsTitle;

  /// No description provided for @methodologySectionHighInDescription.
  ///
  /// In en, this message translates to:
  /// **'A product is marked high in a nutrient when its amount per 100 g or 100 ml is at or above these limits.'**
  String get methodologySectionHighInDescription;

  /// No description provided for @methodologySectionHighInTitle.
  ///
  /// In en, this message translates to:
  /// **'High in sugar, fat, saturated fat or salt'**
  String get methodologySectionHighInTitle;

  /// No description provided for @methodologySectionHypertensionDescription.
  ///
  /// In en, this message translates to:
  /// **'For members with high blood pressure, we flag products with a lot of salt.'**
  String get methodologySectionHypertensionDescription;

  /// No description provided for @methodologySectionHypertensionTitle.
  ///
  /// In en, this message translates to:
  /// **'Blood pressure'**
  String get methodologySectionHypertensionTitle;

  /// No description provided for @methodologySectionInfantDescription.
  ///
  /// In en, this message translates to:
  /// **'For babies and toddlers, we flag added sugar, added salt, honey and caffeine, and high sugar or salt.'**
  String get methodologySectionInfantDescription;

  /// No description provided for @methodologySectionInfantTitle.
  ///
  /// In en, this message translates to:
  /// **'Babies and toddlers'**
  String get methodologySectionInfantTitle;

  /// No description provided for @methodologySectionNutriscore2023Description.
  ///
  /// In en, this message translates to:
  /// **'We calculate a Nutri-Score grade from the label, using the 2023 update of the method. It is calculated by SmartNutri; it is not an FSSAI rating.'**
  String get methodologySectionNutriscore2023Description;

  /// No description provided for @methodologySectionNutriscore2023Title.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score (calculated by SmartNutri)'**
  String get methodologySectionNutriscore2023Title;

  /// No description provided for @methodologySectionSupplementsDescription.
  ///
  /// In en, this message translates to:
  /// **'Protein powders, whey and other supplements get no Nutri-Score grade and are never suggested as alternatives. We still check allergens, diet, claims and each member\'s rules, and add a caution for children and teenagers (an avoid under 2). When a label lists whey or a protein isolate, or has 50 g or more protein per 100 g, the confirm screen asks whether it is a supplement, and such products are left out of protein-sorted results for members under 18.'**
  String get methodologySectionSupplementsDescription;

  /// No description provided for @methodologySectionSupplementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Supplements'**
  String get methodologySectionSupplementsTitle;

  /// No description provided for @methodologySectionWeightLossDescription.
  ///
  /// In en, this message translates to:
  /// **'For members losing weight, we flag energy-dense products and low Nutri-Score grades, and for adults (18 and over) note products with good protein for their calories.'**
  String get methodologySectionWeightLossDescription;

  /// No description provided for @methodologySectionWeightLossTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight loss'**
  String get methodologySectionWeightLossTitle;

  /// No description provided for @methodologySourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get methodologySourcesTitle;

  /// No description provided for @methodologyTitle.
  ///
  /// In en, this message translates to:
  /// **'How we score'**
  String get methodologyTitle;

  /// No description provided for @methodologyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the scoring rules right now. Please try again in a moment.'**
  String get methodologyUnavailable;

  /// No description provided for @methodologyUrlUnverified.
  ///
  /// In en, this message translates to:
  /// **'Link not yet checked'**
  String get methodologyUrlUnverified;

  /// No description provided for @methodologyValues.
  ///
  /// In en, this message translates to:
  /// **'Rule values'**
  String get methodologyValues;

  /// No description provided for @methodologyVersion.
  ///
  /// In en, this message translates to:
  /// **'Rules version {version}'**
  String methodologyVersion(String version);

  /// No description provided for @modesCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current mode: {mode}'**
  String modesCurrent(String mode);

  /// No description provided for @modesMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get modesMore;

  /// No description provided for @modesMoreTitle.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get modesMoreTitle;

  /// No description provided for @modesNameAllergyDiet.
  ///
  /// In en, this message translates to:
  /// **'Allergy or diet'**
  String get modesNameAllergyDiet;

  /// No description provided for @modesNameEatBetter.
  ///
  /// In en, this message translates to:
  /// **'Eating better'**
  String get modesNameEatBetter;

  /// No description provided for @modesNameFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get modesNameFamily;

  /// No description provided for @modesNameGym.
  ///
  /// In en, this message translates to:
  /// **'Gym and fitness'**
  String get modesNameGym;

  /// No description provided for @modesNameHealthCondition.
  ///
  /// In en, this message translates to:
  /// **'Health condition'**
  String get modesNameHealthCondition;

  /// No description provided for @modesNameWeightLoss.
  ///
  /// In en, this message translates to:
  /// **'Weight loss'**
  String get modesNameWeightLoss;

  /// No description provided for @modesSameChecks.
  ///
  /// In en, this message translates to:
  /// **'Scanning, results and allergy checks are the same in every mode.'**
  String get modesSameChecks;

  /// No description provided for @modesSwitchTo.
  ///
  /// In en, this message translates to:
  /// **'Switch to {mode}'**
  String modesSwitchTo(String mode);

  /// No description provided for @modesSwitcherLabel.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get modesSwitcherLabel;

  /// No description provided for @navCompare.
  ///
  /// In en, this message translates to:
  /// **'Compare'**
  String get navCompare;

  /// No description provided for @navDiary.
  ///
  /// In en, this message translates to:
  /// **'Diary'**
  String get navDiary;

  /// No description provided for @navFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get navFamily;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navHowWeScore.
  ///
  /// In en, this message translates to:
  /// **'How we score'**
  String get navHowWeScore;

  /// No description provided for @navLabel.
  ///
  /// In en, this message translates to:
  /// **'Main navigation'**
  String get navLabel;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get navProtein;

  /// No description provided for @navScan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get navScan;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navYouAndMore.
  ///
  /// In en, this message translates to:
  /// **'You & more'**
  String get navYouAndMore;

  /// No description provided for @notfoundGoToLabel.
  ///
  /// In en, this message translates to:
  /// **'We don\'t know this product yet — photograph its label'**
  String get notfoundGoToLabel;

  /// No description provided for @nutrientCarbsG.
  ///
  /// In en, this message translates to:
  /// **'carbohydrate'**
  String get nutrientCarbsG;

  /// No description provided for @nutrientEnergyKcal.
  ///
  /// In en, this message translates to:
  /// **'energy (calories)'**
  String get nutrientEnergyKcal;

  /// No description provided for @nutrientFatG.
  ///
  /// In en, this message translates to:
  /// **'fat'**
  String get nutrientFatG;

  /// No description provided for @nutrientProteinG.
  ///
  /// In en, this message translates to:
  /// **'protein'**
  String get nutrientProteinG;

  /// No description provided for @nutrientSalt.
  ///
  /// In en, this message translates to:
  /// **'salt'**
  String get nutrientSalt;

  /// No description provided for @nutrientSatFat.
  ///
  /// In en, this message translates to:
  /// **'saturated fat'**
  String get nutrientSatFat;

  /// No description provided for @nutrientServingSizeG.
  ///
  /// In en, this message translates to:
  /// **'serving size'**
  String get nutrientServingSizeG;

  /// No description provided for @nutrientSodiumMg.
  ///
  /// In en, this message translates to:
  /// **'sodium'**
  String get nutrientSodiumMg;

  /// No description provided for @nutrientSugarsG.
  ///
  /// In en, this message translates to:
  /// **'sugars'**
  String get nutrientSugarsG;

  /// No description provided for @nutriscoreCalculatedBy.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score calculated by SmartNutri'**
  String get nutriscoreCalculatedBy;

  /// No description provided for @nutriscoreInsufficientData.
  ///
  /// In en, this message translates to:
  /// **'Not enough label data to calculate a Nutri-Score.'**
  String get nutriscoreInsufficientData;

  /// No description provided for @nutriscoreNotScoredSupplement.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score is not calculated for supplements.'**
  String get nutriscoreNotScoredSupplement;

  /// No description provided for @policyOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the page. Please try again.'**
  String get policyOpenFailed;

  /// No description provided for @productClaimsHeading.
  ///
  /// In en, this message translates to:
  /// **'Claims on the label, checked by SmartNutri'**
  String get productClaimsHeading;

  /// No description provided for @productLabelSays.
  ///
  /// In en, this message translates to:
  /// **'Label says: {claim}'**
  String productLabelSays(String claim);

  /// No description provided for @productMetaDescription.
  ///
  /// In en, this message translates to:
  /// **'Nutrition facts, Nutri-Score calculated by SmartNutri, and ingredients for this packaged food. Information, not medical advice.'**
  String get productMetaDescription;

  /// No description provided for @productMetaTitle.
  ///
  /// In en, this message translates to:
  /// **'{name} – nutrition facts | SmartNutri'**
  String productMetaTitle(String name);

  /// No description provided for @productNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'Check the barcode number. You can also sign in and photograph the label to add this product.'**
  String get productNotFoundBody;

  /// No description provided for @productPublicCta.
  ///
  /// In en, this message translates to:
  /// **'Check it for your family'**
  String get productPublicCta;

  /// No description provided for @profileBody.
  ///
  /// In en, this message translates to:
  /// **'Your account, language and privacy settings will be here.'**
  String get profileBody;

  /// No description provided for @profileComingSoonBody.
  ///
  /// In en, this message translates to:
  /// **'Language, privacy and account settings will appear here.'**
  String get profileComingSoonBody;

  /// No description provided for @profileComingSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings are coming soon'**
  String get profileComingSoonTitle;

  /// No description provided for @profileGiveConsent.
  ///
  /// In en, this message translates to:
  /// **'Agree'**
  String get profileGiveConsent;

  /// No description provided for @profileGroupAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileGroupAccount;

  /// No description provided for @profileGroupDanger.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get profileGroupDanger;

  /// No description provided for @profileGroupPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get profileGroupPreferences;

  /// No description provided for @profileGroupPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get profileGroupPrivacy;

  /// No description provided for @profileHubConsents.
  ///
  /// In en, this message translates to:
  /// **'Consents'**
  String get profileHubConsents;

  /// No description provided for @profileHubConsentsBody.
  ///
  /// In en, this message translates to:
  /// **'What you agreed to, and changing it'**
  String get profileHubConsentsBody;

  /// No description provided for @profileHubFeatures.
  ///
  /// In en, this message translates to:
  /// **'All features'**
  String get profileHubFeatures;

  /// No description provided for @profileHubPrivacyTerms.
  ///
  /// In en, this message translates to:
  /// **'Privacy and terms'**
  String get profileHubPrivacyTerms;

  /// No description provided for @profileHubQuickAdd.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get profileHubQuickAdd;

  /// No description provided for @profileHubSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get profileHubSettings;

  /// No description provided for @profilePrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy and consent'**
  String get profilePrivacyTitle;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @proteinComparePriceScoop.
  ///
  /// In en, this message translates to:
  /// **'Price per scoop'**
  String get proteinComparePriceScoop;

  /// No description provided for @proteinCompareProtein100kcal.
  ///
  /// In en, this message translates to:
  /// **'Protein per 100 kcal'**
  String get proteinCompareProtein100kcal;

  /// No description provided for @proteinCompareProteinServing.
  ///
  /// In en, this message translates to:
  /// **'Protein per serving'**
  String get proteinCompareProteinServing;

  /// No description provided for @proteinCompareSugar.
  ///
  /// In en, this message translates to:
  /// **'Sugars'**
  String get proteinCompareSugar;

  /// No description provided for @proteinGuide.
  ///
  /// In en, this message translates to:
  /// **'Daily protein guide: {target} g, based on {per_kg} g per kg. Information, not medical advice.'**
  String proteinGuide(String per_kg, String target);

  /// No description provided for @proteinGuideAdjusted.
  ///
  /// In en, this message translates to:
  /// **'Daily protein guide: {target} g, based on {per_kg} g per kg of an adjusted weight. Information, not medical advice.'**
  String proteinGuideAdjusted(String per_kg, String target);

  /// No description provided for @proteinGuideLean.
  ///
  /// In en, this message translates to:
  /// **'Daily protein guide: {target} g, based on {per_kg} g per kg of lean mass. Information, not medical advice.'**
  String proteinGuideLean(String per_kg, String target);

  /// No description provided for @proteinKidneyNote.
  ///
  /// In en, this message translates to:
  /// **'If you have kidney disease, ask your doctor before eating more protein.'**
  String get proteinKidneyNote;

  /// No description provided for @proteinLeftToday.
  ///
  /// In en, this message translates to:
  /// **'{left} g left today'**
  String proteinLeftToday(String left);

  /// No description provided for @proteinNoTarget.
  ///
  /// In en, this message translates to:
  /// **'No daily protein guide yet. Add weight and year of birth for an adult to see one.'**
  String get proteinNoTarget;

  /// No description provided for @proteinNotOnLabel.
  ///
  /// In en, this message translates to:
  /// **'Not on the label'**
  String get proteinNotOnLabel;

  /// No description provided for @proteinPackSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Pack size (g)'**
  String get proteinPackSizeLabel;

  /// No description provided for @proteinPer100g.
  ///
  /// In en, this message translates to:
  /// **'Protein per 100 g'**
  String get proteinPer100g;

  /// No description provided for @proteinPer100kcal.
  ///
  /// In en, this message translates to:
  /// **'Protein per 100 kcal'**
  String get proteinPer100kcal;

  /// No description provided for @proteinPerServing.
  ///
  /// In en, this message translates to:
  /// **'Protein per serving'**
  String get proteinPerServing;

  /// No description provided for @proteinPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price of the pack'**
  String get proteinPriceLabel;

  /// No description provided for @proteinPriceNote.
  ///
  /// In en, this message translates to:
  /// **'The price you type is used on this screen only and is never saved.'**
  String get proteinPriceNote;

  /// No description provided for @proteinPricePerScoop.
  ///
  /// In en, this message translates to:
  /// **'Price per scoop'**
  String get proteinPricePerScoop;

  /// No description provided for @proteinProgress.
  ///
  /// In en, this message translates to:
  /// **'{total} g of {target} g'**
  String proteinProgress(String target, String total);

  /// No description provided for @proteinSortHigher.
  ///
  /// In en, this message translates to:
  /// **'Higher protein'**
  String get proteinSortHigher;

  /// No description provided for @proteinSwapsEmpty.
  ///
  /// In en, this message translates to:
  /// **'We did not find a higher-protein option of this kind.'**
  String get proteinSwapsEmpty;

  /// No description provided for @proteinSwapsNoneLogged.
  ///
  /// In en, this message translates to:
  /// **'Log something today and we will suggest higher-protein options for it.'**
  String get proteinSwapsNoneLogged;

  /// No description provided for @proteinSwapsTitle.
  ///
  /// In en, this message translates to:
  /// **'Higher-protein options'**
  String get proteinSwapsTitle;

  /// No description provided for @proteinTitle.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get proteinTitle;

  /// No description provided for @reasonAddedSugars.
  ///
  /// In en, this message translates to:
  /// **'Contains added sugars: {ingredients}.'**
  String reasonAddedSugars(String ingredients);

  /// No description provided for @reasonAgeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Add this member\'s birth year: this food may not suit young children or babies.'**
  String get reasonAgeUnknown;

  /// No description provided for @reasonAllergenContains.
  ///
  /// In en, this message translates to:
  /// **'Contains {allergen}, which is on your avoid list.'**
  String reasonAllergenContains(String allergen);

  /// No description provided for @reasonAllergenIngredientsUnverified.
  ///
  /// In en, this message translates to:
  /// **'These ingredients come from a public database and were not checked against the pack. Check the label for {allergen}.'**
  String reasonAllergenIngredientsUnverified(String allergen);

  /// No description provided for @reasonAllergenMayContain.
  ///
  /// In en, this message translates to:
  /// **'May contain {allergen}, which is on your avoid list.'**
  String reasonAllergenMayContain(String allergen);

  /// No description provided for @reasonAllergenUnknown.
  ///
  /// In en, this message translates to:
  /// **'We can\'t tell whether this contains {allergen}.'**
  String reasonAllergenUnknown(String allergen);

  /// No description provided for @reasonAllergenUnrecognised.
  ///
  /// In en, this message translates to:
  /// **'We can only search the label for the exact word \"{allergen}\". Check the ingredients yourself.'**
  String reasonAllergenUnrecognised(String allergen);

  /// No description provided for @reasonCarbsPerServingHigh.
  ///
  /// In en, this message translates to:
  /// **'{carbs_g} g carbohydrate {basis, select, per_serving {per serving} other {per 100 g/ml}}. This may not suit your condition; check with your doctor.'**
  String reasonCarbsPerServingHigh(String basis, String carbs_g);

  /// No description provided for @reasonCardioRiskHighIn.
  ///
  /// In en, this message translates to:
  /// **'High in {high_in}. People managing blood sugar are often advised to limit these; check with your doctor.'**
  String reasonCardioRiskHighIn(String high_in);

  /// No description provided for @reasonChildCaffeine.
  ///
  /// In en, this message translates to:
  /// **'Contains caffeine, which is not recommended for children.'**
  String get reasonChildCaffeine;

  /// No description provided for @reasonChildSaltHigh.
  ///
  /// In en, this message translates to:
  /// **'{salt_g} g salt per 100 g/ml is high for a child.'**
  String reasonChildSaltHigh(String salt_g);

  /// No description provided for @reasonChildSugarHigh.
  ///
  /// In en, this message translates to:
  /// **'{basis, select, per_serving {One serving} other {100 g/ml}} gives {pct}% of a child\'s daily sugar limit (about {limit_g} g a day). That is high for a child.'**
  String reasonChildSugarHigh(String basis, String limit_g, String pct);

  /// No description provided for @reasonChildSugarModerate.
  ///
  /// In en, this message translates to:
  /// **'{basis, select, per_serving {One serving} other {100 g/ml}} gives {pct}% of a child\'s daily sugar limit (about {limit_g} g a day). That is on the higher side for a child.'**
  String reasonChildSugarModerate(String basis, String limit_g, String pct);

  /// No description provided for @reasonConditionUnrecognised.
  ///
  /// In en, this message translates to:
  /// **'We do not have guidance for \"{condition}\" yet.'**
  String reasonConditionUnrecognised(String condition);

  /// No description provided for @reasonCustomAlert.
  ///
  /// In en, this message translates to:
  /// **'Contains {alert}: {ingredients}.'**
  String reasonCustomAlert(String alert, String ingredients);

  /// No description provided for @reasonCustomAlertUnknown.
  ///
  /// In en, this message translates to:
  /// **'These alerts couldn\'t be checked: {alerts}.'**
  String reasonCustomAlertUnknown(String alerts);

  /// No description provided for @reasonDietIngredientsUnverified.
  ///
  /// In en, this message translates to:
  /// **'These ingredients come from a public database and were not checked against the pack. Check the label to see if it fits the {diet} diet.'**
  String reasonDietIngredientsUnverified(String diet);

  /// No description provided for @reasonDietUnknown.
  ///
  /// In en, this message translates to:
  /// **'We can\'t tell whether this fits the {diet} diet.'**
  String reasonDietUnknown(String diet);

  /// No description provided for @reasonDietViolation.
  ///
  /// In en, this message translates to:
  /// **'May not match the {diet} diet: {ingredients}.'**
  String reasonDietViolation(String diet, String ingredients);

  /// No description provided for @reasonEnergyDense.
  ///
  /// In en, this message translates to:
  /// **'This is an energy-dense food ({energy_kcal} kcal per 100 g/ml). Consider a smaller portion.'**
  String reasonEnergyDense(String energy_kcal);

  /// No description provided for @reasonGoodProteinDensity.
  ///
  /// In en, this message translates to:
  /// **'A good amount of protein for its calories.'**
  String get reasonGoodProteinDensity;

  /// No description provided for @reasonHiddenSugars.
  ///
  /// In en, this message translates to:
  /// **'Contains sugars listed under other names: {ingredients}.'**
  String reasonHiddenSugars(String ingredients);

  /// No description provided for @reasonInfantAddedSalt.
  ///
  /// In en, this message translates to:
  /// **'Contains added salt, which is not recommended for children under 2.'**
  String get reasonInfantAddedSalt;

  /// No description provided for @reasonInfantAddedSugar.
  ///
  /// In en, this message translates to:
  /// **'Contains added sugar, which is not recommended for children under 2.'**
  String get reasonInfantAddedSugar;

  /// No description provided for @reasonInfantCaffeine.
  ///
  /// In en, this message translates to:
  /// **'Contains caffeine, which is not recommended for children under 2.'**
  String get reasonInfantCaffeine;

  /// No description provided for @reasonInfantHoney.
  ///
  /// In en, this message translates to:
  /// **'Contains honey, which should not be given to babies under 1 year. For toddlers, check with your doctor.'**
  String get reasonInfantHoney;

  /// No description provided for @reasonInfantSaltHigh.
  ///
  /// In en, this message translates to:
  /// **'{salt_g} g salt per 100 g/ml is high for a child under 2.'**
  String reasonInfantSaltHigh(String salt_g);

  /// No description provided for @reasonInfantSugarHigh.
  ///
  /// In en, this message translates to:
  /// **'{sugars_g} g sugar per 100 g/ml is high for a child under 2.'**
  String reasonInfantSugarHigh(String sugars_g);

  /// No description provided for @reasonIngredientsMissing.
  ///
  /// In en, this message translates to:
  /// **'The ingredients list was not readable, so some checks could not be done.'**
  String get reasonIngredientsMissing;

  /// No description provided for @reasonMisleadingSugarClaim.
  ///
  /// In en, this message translates to:
  /// **'The pack says \"{claim}\", but the label data does not support this claim.'**
  String reasonMisleadingSugarClaim(String claim);

  /// No description provided for @reasonNutrientMissing.
  ///
  /// In en, this message translates to:
  /// **'The label does not show {nutrient}, so this check could not be done.'**
  String reasonNutrientMissing(String nutrient);

  /// No description provided for @reasonNutriscoreLow.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score {grade} points to lower overall nutrition quality.'**
  String reasonNutriscoreLow(String grade);

  /// No description provided for @reasonSaltHigh.
  ///
  /// In en, this message translates to:
  /// **'High in salt: {salt_g} g per 100 g/ml.'**
  String reasonSaltHigh(String salt_g);

  /// No description provided for @reasonSaltModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate salt: {salt_g} g per 100 g/ml.'**
  String reasonSaltModerate(String salt_g);

  /// No description provided for @reasonSodiumAdditives.
  ///
  /// In en, this message translates to:
  /// **'Contains sodium-based additives: {ingredients}.'**
  String reasonSodiumAdditives(String ingredients);

  /// No description provided for @reasonSugarHigh.
  ///
  /// In en, this message translates to:
  /// **'High in sugar: {sugars_g} g per 100 g/ml.'**
  String reasonSugarHigh(String sugars_g);

  /// No description provided for @reasonSugarModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate sugar: {sugars_g} g per 100 g/ml.'**
  String reasonSugarModerate(String sugars_g);

  /// No description provided for @reasonSupplementChild.
  ///
  /// In en, this message translates to:
  /// **'This is a supplement, which is not recommended for children and teenagers. Check with your doctor first.'**
  String get reasonSupplementChild;

  /// No description provided for @reasonSupplementInfant.
  ///
  /// In en, this message translates to:
  /// **'This is a supplement, which is not recommended for children under 2.'**
  String get reasonSupplementInfant;

  /// No description provided for @reasonVariantCustomAlertFlagOnly.
  ///
  /// In en, this message translates to:
  /// **'The product data says it contains sweeteners.'**
  String get reasonVariantCustomAlertFlagOnly;

  /// No description provided for @reasonVariantDietViolationMarkOnly.
  ///
  /// In en, this message translates to:
  /// **'The pack has the brown non-vegetarian mark, so this may not match the {diet} diet.'**
  String reasonVariantDietViolationMarkOnly(String diet);

  /// No description provided for @reasonVariantNutrientMissingLowConfidence.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t read {nutrient} clearly on the label, so this check could not be done.'**
  String reasonVariantNutrientMissingLowConfidence(String nutrient);

  /// No description provided for @recipesAddIngredient.
  ///
  /// In en, this message translates to:
  /// **'Add ingredient'**
  String get recipesAddIngredient;

  /// No description provided for @recipesCookedWeight.
  ///
  /// In en, this message translates to:
  /// **'Cooked weight (g)'**
  String get recipesCookedWeight;

  /// No description provided for @recipesCookedWeightTip.
  ///
  /// In en, this message translates to:
  /// **'Weigh the pot after cooking for the best accuracy.'**
  String get recipesCookedWeightTip;

  /// No description provided for @recipesDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete recipe'**
  String get recipesDelete;

  /// No description provided for @recipesDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this recipe? Meals you already logged keep their values.'**
  String get recipesDeleteConfirm;

  /// No description provided for @recipesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No recipes yet'**
  String get recipesEmpty;

  /// No description provided for @recipesIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some ingredients don\'t show this value, so the real amount may be higher.'**
  String get recipesIncomplete;

  /// No description provided for @recipesIngredientUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This ingredient was deleted. Replace it to save the recipe.'**
  String get recipesIngredientUnavailable;

  /// No description provided for @recipesIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get recipesIngredients;

  /// No description provided for @recipesLogServing.
  ///
  /// In en, this message translates to:
  /// **'Log a serving'**
  String get recipesLogServing;

  /// No description provided for @recipesName.
  ///
  /// In en, this message translates to:
  /// **'Recipe name'**
  String get recipesName;

  /// No description provided for @recipesPer100g.
  ///
  /// In en, this message translates to:
  /// **'Per 100 g'**
  String get recipesPer100g;

  /// No description provided for @recipesPerServing.
  ///
  /// In en, this message translates to:
  /// **'Per serving'**
  String get recipesPerServing;

  /// No description provided for @recipesSave.
  ///
  /// In en, this message translates to:
  /// **'Save recipe'**
  String get recipesSave;

  /// No description provided for @recipesSaved.
  ///
  /// In en, this message translates to:
  /// **'Recipe saved'**
  String get recipesSaved;

  /// No description provided for @recipesServings.
  ///
  /// In en, this message translates to:
  /// **'Number of servings'**
  String get recipesServings;

  /// No description provided for @recipesTitle.
  ///
  /// In en, this message translates to:
  /// **'Recipe'**
  String get recipesTitle;

  /// No description provided for @reportButton.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get reportButton;

  /// No description provided for @reportCaffeine.
  ///
  /// In en, this message translates to:
  /// **'Contains caffeine'**
  String get reportCaffeine;

  /// No description provided for @reportNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Please don\'t include personal or health details.'**
  String get reportNoteHint;

  /// No description provided for @reportNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Tell us more (optional)'**
  String get reportNoteLabel;

  /// No description provided for @reportReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'What\'s wrong?'**
  String get reportReasonLabel;

  /// No description provided for @reportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get reportReasonOther;

  /// No description provided for @reportReasonWrongIngredients.
  ///
  /// In en, this message translates to:
  /// **'The ingredients are wrong'**
  String get reportReasonWrongIngredients;

  /// No description provided for @reportReasonWrongProduct.
  ///
  /// In en, this message translates to:
  /// **'This is a different product'**
  String get reportReasonWrongProduct;

  /// No description provided for @reportReasonWrongValues.
  ///
  /// In en, this message translates to:
  /// **'The nutrition values are wrong'**
  String get reportReasonWrongValues;

  /// No description provided for @reportSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get reportSubmit;

  /// No description provided for @reportSweeteners.
  ///
  /// In en, this message translates to:
  /// **'Contains sweeteners'**
  String get reportSweeteners;

  /// No description provided for @reportThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks. We\'ll review this product\'s data.'**
  String get reportThanks;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s wrong with this product\'s data?'**
  String get reportTitle;

  /// No description provided for @resultFactsLabel.
  ///
  /// In en, this message translates to:
  /// **'Product facts'**
  String get resultFactsLabel;

  /// No description provided for @resultFamilyTitle.
  ///
  /// In en, this message translates to:
  /// **'For your family'**
  String get resultFamilyTitle;

  /// No description provided for @resultForMember.
  ///
  /// In en, this message translates to:
  /// **'For {name}'**
  String resultForMember(String name);

  /// No description provided for @resultGrade.
  ///
  /// In en, this message translates to:
  /// **'Nutri-Score {grade}'**
  String resultGrade(String grade);

  /// No description provided for @resultHighInTitle.
  ///
  /// In en, this message translates to:
  /// **'High in'**
  String get resultHighInTitle;

  /// No description provided for @resultIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients'**
  String get resultIngredients;

  /// No description provided for @resultLoadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Checking it for your family…'**
  String get resultLoadingTitle;

  /// No description provided for @resultMembersTitle.
  ///
  /// In en, this message translates to:
  /// **'For your family'**
  String get resultMembersTitle;

  /// No description provided for @resultMoreActions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get resultMoreActions;

  /// No description provided for @resultNoIngredients.
  ///
  /// In en, this message translates to:
  /// **'Ingredients not available'**
  String get resultNoIngredients;

  /// No description provided for @resultNotOnLabel.
  ///
  /// In en, this message translates to:
  /// **'Not on the label'**
  String get resultNotOnLabel;

  /// No description provided for @resultNutritionTitle.
  ///
  /// In en, this message translates to:
  /// **'Nutrition per 100 g/ml'**
  String get resultNutritionTitle;

  /// No description provided for @resultProductPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo of {name}'**
  String resultProductPhoto(String name);

  /// No description provided for @resultScanAnother.
  ///
  /// In en, this message translates to:
  /// **'Scan another product'**
  String get resultScanAnother;

  /// No description provided for @resultSuitsJump.
  ///
  /// In en, this message translates to:
  /// **'{name}: {status}. Go to the result'**
  String resultSuitsJump(String name, String status);

  /// No description provided for @resultTitle.
  ///
  /// In en, this message translates to:
  /// **'Result'**
  String get resultTitle;

  /// No description provided for @resultWhoItSuits.
  ///
  /// In en, this message translates to:
  /// **'For each person'**
  String get resultWhoItSuits;

  /// No description provided for @resultYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get resultYou;

  /// No description provided for @scanCameraDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera access is off. You can type the barcode instead.'**
  String get scanCameraDenied;

  /// No description provided for @scanCameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No camera found. You can type the barcode instead.'**
  String get scanCameraUnavailable;

  /// No description provided for @scanHoldSteady.
  ///
  /// In en, this message translates to:
  /// **'Hold steady'**
  String get scanHoldSteady;

  /// No description provided for @scanInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the 8, 12, 13 or 14 digits under the barcode.'**
  String get scanInvalid;

  /// No description provided for @scanLabelHint.
  ///
  /// In en, this message translates to:
  /// **'No barcode? Photograph the label instead.'**
  String get scanLabelHint;

  /// No description provided for @scanManualEntry.
  ///
  /// In en, this message translates to:
  /// **'Or type the barcode'**
  String get scanManualEntry;

  /// No description provided for @scanManualPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'e.g. 8901063201089'**
  String get scanManualPlaceholder;

  /// No description provided for @scanNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find this product yet.'**
  String get scanNotFound;

  /// No description provided for @scanOffUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The product database is busy right now. Please try again in a moment.'**
  String get scanOffUnavailable;

  /// No description provided for @scanRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get scanRetry;

  /// No description provided for @scanScanning.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the barcode'**
  String get scanScanning;

  /// No description provided for @scanSubmit.
  ///
  /// In en, this message translates to:
  /// **'Check this product'**
  String get scanSubmit;

  /// No description provided for @scanSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Point your camera at the barcode, or type the number below.'**
  String get scanSubtitle;

  /// No description provided for @scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan a barcode'**
  String get scanTitle;

  /// No description provided for @scanTorchOff.
  ///
  /// In en, this message translates to:
  /// **'Turn the torch off'**
  String get scanTorchOff;

  /// No description provided for @scanTorchOn.
  ///
  /// In en, this message translates to:
  /// **'Turn the torch on'**
  String get scanTorchOn;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Find a product by name or brand, then open it or compare it.'**
  String get searchHint;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No products found.'**
  String get searchNoResults;

  /// No description provided for @searchOffDegraded.
  ///
  /// In en, this message translates to:
  /// **'More results will be added later.'**
  String get searchOffDegraded;

  /// No description provided for @searchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search by name or brand'**
  String get searchPlaceholder;

  /// No description provided for @searchSortLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get searchSortLabel;

  /// No description provided for @searchSortRelevance.
  ///
  /// In en, this message translates to:
  /// **'Best match'**
  String get searchSortRelevance;

  /// No description provided for @searchSourceOff.
  ///
  /// In en, this message translates to:
  /// **'Open Food Facts'**
  String get searchSourceOff;

  /// No description provided for @searchSourceOurs.
  ///
  /// In en, this message translates to:
  /// **'SmartNutri'**
  String get searchSourceOurs;

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search products'**
  String get searchTitle;

  /// No description provided for @searchTooShort.
  ///
  /// In en, this message translates to:
  /// **'Type at least 3 letters.'**
  String get searchTooShort;

  /// No description provided for @settingsAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About SmartNutri'**
  String get settingsAboutTitle;

  /// No description provided for @settingsAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsAccountTitle;

  /// No description provided for @settingsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account, your family profiles and health data, scans, food logs and label photos. Products you added stay in the shared catalogue without your name. This can\'t be undone.'**
  String get settingsDeleteBody;

  /// No description provided for @settingsDeleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settingsDeleteButton;

  /// No description provided for @settingsDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get settingsDeleteConfirm;

  /// No description provided for @settingsDeleteConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm'**
  String settingsDeleteConfirmLabel(String word);

  /// No description provided for @settingsDeleteConfirmWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get settingsDeleteConfirmWord;

  /// No description provided for @settingsDeleteDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account permanently?'**
  String get settingsDeleteDialogTitle;

  /// No description provided for @settingsDeleteRetrying.
  ///
  /// In en, this message translates to:
  /// **'Still deleting. Trying again…'**
  String get settingsDeleteRetrying;

  /// No description provided for @settingsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settingsDeleteTitle;

  /// No description provided for @settingsDeleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account…'**
  String get settingsDeleting;

  /// No description provided for @settingsDiaryBodyFat.
  ///
  /// In en, this message translates to:
  /// **'Body fat %'**
  String get settingsDiaryBodyFat;

  /// No description provided for @settingsDiaryMeals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get settingsDiaryMeals;

  /// No description provided for @settingsDiaryNumbersHideAll.
  ///
  /// In en, this message translates to:
  /// **'Hide all numbers'**
  String get settingsDiaryNumbersHideAll;

  /// No description provided for @settingsDiaryNumbersHideEnergy.
  ///
  /// In en, this message translates to:
  /// **'Hide calories'**
  String get settingsDiaryNumbersHideEnergy;

  /// No description provided for @settingsDiaryNumbersHideNote.
  ///
  /// In en, this message translates to:
  /// **'You can still log food. Your guide keeps working in the background.'**
  String get settingsDiaryNumbersHideNote;

  /// No description provided for @settingsDiaryNumbersShow.
  ///
  /// In en, this message translates to:
  /// **'Show numbers'**
  String get settingsDiaryNumbersShow;

  /// No description provided for @settingsDiaryNumbersTitle.
  ///
  /// In en, this message translates to:
  /// **'Numbers'**
  String get settingsDiaryNumbersTitle;

  /// No description provided for @settingsDiaryReset.
  ///
  /// In en, this message translates to:
  /// **'Reset daily guide'**
  String get settingsDiaryReset;

  /// No description provided for @settingsDiaryResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reset your daily guide? Your food log stays.'**
  String get settingsDiaryResetConfirm;

  /// No description provided for @settingsDiaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Diary and daily guide'**
  String get settingsDiaryTitle;

  /// No description provided for @settingsLanguageBody.
  ///
  /// In en, this message translates to:
  /// **'Choose the language for SmartNutri on this device.'**
  String get settingsLanguageBody;

  /// No description provided for @settingsLanguageSystem.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get settingsLanguageSystem;

  /// No description provided for @shareButton.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareButton;

  /// No description provided for @shareCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get shareCopied;

  /// No description provided for @shareCopyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get shareCopyLink;

  /// No description provided for @shareInclude.
  ///
  /// In en, this message translates to:
  /// **'Add a person\'s result (optional)'**
  String get shareInclude;

  /// No description provided for @shareLink.
  ///
  /// In en, this message translates to:
  /// **'Checked with SmartNutri: {url}'**
  String shareLink(String url);

  /// No description provided for @sharePreview.
  ///
  /// In en, this message translates to:
  /// **'Message preview'**
  String get sharePreview;

  /// No description provided for @sharePrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Only the product and its grade are shared, plus the result of anyone you tick. Health details stay private.'**
  String get sharePrivacyNote;

  /// No description provided for @shareRelationChild.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get shareRelationChild;

  /// No description provided for @shareRelationOther.
  ///
  /// In en, this message translates to:
  /// **'Family member'**
  String get shareRelationOther;

  /// No description provided for @shareRelationParent.
  ///
  /// In en, this message translates to:
  /// **'Parent'**
  String get shareRelationParent;

  /// No description provided for @shareRelationSelf.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get shareRelationSelf;

  /// No description provided for @shareRelationSpouse.
  ///
  /// In en, this message translates to:
  /// **'Spouse'**
  String get shareRelationSpouse;

  /// No description provided for @shareResultMember.
  ///
  /// In en, this message translates to:
  /// **'{who}: {status}'**
  String shareResultMember(String status, String who);

  /// No description provided for @shareResultProductOnly.
  ///
  /// In en, this message translates to:
  /// **'{product} — Nutri-Score {grade} (calculated by SmartNutri).'**
  String shareResultProductOnly(String grade, String product);

  /// No description provided for @shareResultProductOnlyUngraded.
  ///
  /// In en, this message translates to:
  /// **'{product} — not enough label data for a Nutri-Score.'**
  String shareResultProductOnlyUngraded(String product);

  /// No description provided for @shareResultText.
  ///
  /// In en, this message translates to:
  /// **'{product} — Nutri-Score {grade} (calculated by SmartNutri). {members}.'**
  String shareResultText(String grade, String members, String product);

  /// No description provided for @shareResultUngraded.
  ///
  /// In en, this message translates to:
  /// **'{product} — not enough label data for a Nutri-Score. {members}.'**
  String shareResultUngraded(String members, String product);

  /// No description provided for @shareWeekly.
  ///
  /// In en, this message translates to:
  /// **'Our week on SmartNutri — products checked: {scans}, items logged: {logged}.'**
  String shareWeekly(String logged, String scans);

  /// No description provided for @shareWeeklyButton.
  ///
  /// In en, this message translates to:
  /// **'Share our week'**
  String get shareWeeklyButton;

  /// No description provided for @shareWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Share on WhatsApp'**
  String get shareWhatsapp;

  /// No description provided for @statusAvoid.
  ///
  /// In en, this message translates to:
  /// **'Avoid'**
  String get statusAvoid;

  /// No description provided for @statusCaution.
  ///
  /// In en, this message translates to:
  /// **'Caution'**
  String get statusCaution;

  /// No description provided for @statusOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get statusOk;

  /// No description provided for @statusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Label unclear'**
  String get statusUnknown;

  /// No description provided for @summaryBandNear.
  ///
  /// In en, this message translates to:
  /// **'Close to limit'**
  String get summaryBandNear;

  /// No description provided for @summaryBandOk.
  ///
  /// In en, this message translates to:
  /// **'Within limit'**
  String get summaryBandOk;

  /// No description provided for @summaryBandOver.
  ///
  /// In en, this message translates to:
  /// **'Over limit'**
  String get summaryBandOver;

  /// No description provided for @summaryBandUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not enough data'**
  String get summaryBandUnknown;

  /// No description provided for @summaryIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Some logged items do not show this value on the label, so the real total may be higher.'**
  String get summaryIncomplete;

  /// No description provided for @summaryKcalInfo.
  ///
  /// In en, this message translates to:
  /// **'Calories are shown for information. There is no personal calorie target yet.'**
  String get summaryKcalInfo;

  /// No description provided for @summaryKcalTotal.
  ///
  /// In en, this message translates to:
  /// **'{total} kcal'**
  String summaryKcalTotal(String total);

  /// No description provided for @summaryLimitsNote.
  ///
  /// In en, this message translates to:
  /// **'Limits pending clinician review.'**
  String get summaryLimitsNote;

  /// No description provided for @summaryNoProteinTarget.
  ///
  /// In en, this message translates to:
  /// **'No protein target for this member'**
  String get summaryNoProteinTarget;

  /// No description provided for @summaryNothingLogged.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged on this day.'**
  String get summaryNothingLogged;

  /// No description provided for @summaryNutrientEnergyKcal.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get summaryNutrientEnergyKcal;

  /// No description provided for @summaryNutrientProteinG.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get summaryNutrientProteinG;

  /// No description provided for @summaryNutrientSaltG.
  ///
  /// In en, this message translates to:
  /// **'Salt'**
  String get summaryNutrientSaltG;

  /// No description provided for @summaryNutrientSugarsG.
  ///
  /// In en, this message translates to:
  /// **'Sugars'**
  String get summaryNutrientSugarsG;

  /// No description provided for @summaryProteinOfTarget.
  ///
  /// In en, this message translates to:
  /// **'{total} g of a {target} g target'**
  String summaryProteinOfTarget(String target, String total);

  /// No description provided for @summarySugarNote.
  ///
  /// In en, this message translates to:
  /// **'Labels show total sugars, including natural sugars, so this total may be higher than added sugar alone.'**
  String get summarySugarNote;

  /// No description provided for @summaryTitleDay.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get summaryTitleDay;

  /// No description provided for @summaryTitleWeek.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get summaryTitleWeek;

  /// No description provided for @summaryTotalG.
  ///
  /// In en, this message translates to:
  /// **'{total} g'**
  String summaryTotalG(String total);

  /// No description provided for @summaryTotalOfLimit.
  ///
  /// In en, this message translates to:
  /// **'{total} g of {limit} g'**
  String summaryTotalOfLimit(String limit, String total);

  /// No description provided for @summaryWeekNote.
  ///
  /// In en, this message translates to:
  /// **'The week is compared with the daily limit for each day something was logged.'**
  String get summaryWeekNote;

  /// No description provided for @targetsActivityLight.
  ///
  /// In en, this message translates to:
  /// **'Lightly active'**
  String get targetsActivityLight;

  /// No description provided for @targetsActivityLightHint.
  ///
  /// In en, this message translates to:
  /// **'On your feet part of the day, or light exercise 1 to 3 days a week'**
  String get targetsActivityLightHint;

  /// No description provided for @targetsActivityModerate.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get targetsActivityModerate;

  /// No description provided for @targetsActivityModerateHint.
  ///
  /// In en, this message translates to:
  /// **'An active job, or exercise 3 to 5 days a week'**
  String get targetsActivityModerateHint;

  /// No description provided for @targetsActivitySedentary.
  ///
  /// In en, this message translates to:
  /// **'Mostly sitting'**
  String get targetsActivitySedentary;

  /// No description provided for @targetsActivitySedentaryHint.
  ///
  /// In en, this message translates to:
  /// **'Desk work and little walking'**
  String get targetsActivitySedentaryHint;

  /// No description provided for @targetsActivityVery.
  ///
  /// In en, this message translates to:
  /// **'Very active'**
  String get targetsActivityVery;

  /// No description provided for @targetsActivityVeryHint.
  ///
  /// In en, this message translates to:
  /// **'Hard physical work, or hard training 6 to 7 days a week'**
  String get targetsActivityVeryHint;

  /// No description provided for @targetsBodyFatHint.
  ///
  /// In en, this message translates to:
  /// **'If you know it, for example from a body-composition scale, we base your protein guide on lean mass. If you leave it blank, we use your weight.'**
  String get targetsBodyFatHint;

  /// No description provided for @targetsBodyFatLabel.
  ///
  /// In en, this message translates to:
  /// **'Body fat % (optional)'**
  String get targetsBodyFatLabel;

  /// No description provided for @targetsBodyFatOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Please enter a number between {min} and {max}.'**
  String targetsBodyFatOutOfRange(String max, String min);

  /// No description provided for @targetsCarbs.
  ///
  /// In en, this message translates to:
  /// **'Carbs'**
  String get targetsCarbs;

  /// No description provided for @targetsDirectionGain.
  ///
  /// In en, this message translates to:
  /// **'Gain slowly'**
  String get targetsDirectionGain;

  /// No description provided for @targetsDirectionLose.
  ///
  /// In en, this message translates to:
  /// **'Lose weight slowly'**
  String get targetsDirectionLose;

  /// No description provided for @targetsDirectionMaintain.
  ///
  /// In en, this message translates to:
  /// **'Stay the same'**
  String get targetsDirectionMaintain;

  /// No description provided for @targetsEnergy.
  ///
  /// In en, this message translates to:
  /// **'Calories'**
  String get targetsEnergy;

  /// No description provided for @targetsFat.
  ///
  /// In en, this message translates to:
  /// **'Fat'**
  String get targetsFat;

  /// No description provided for @targetsFieldActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity level'**
  String get targetsFieldActivity;

  /// No description provided for @targetsFieldBirthYear.
  ///
  /// In en, this message translates to:
  /// **'Birth year'**
  String get targetsFieldBirthYear;

  /// No description provided for @targetsFieldBodyFat.
  ///
  /// In en, this message translates to:
  /// **'Body fat'**
  String get targetsFieldBodyFat;

  /// No description provided for @targetsFieldHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get targetsFieldHeight;

  /// No description provided for @targetsFieldSex.
  ///
  /// In en, this message translates to:
  /// **'Sex'**
  String get targetsFieldSex;

  /// No description provided for @targetsFieldWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get targetsFieldWeight;

  /// No description provided for @targetsFlagAverageSexReference.
  ///
  /// In en, this message translates to:
  /// **'This guide uses an in-between estimate.'**
  String get targetsFlagAverageSexReference;

  /// No description provided for @targetsFlagCarbsBelowReference.
  ///
  /// In en, this message translates to:
  /// **'Carbs are below the usual minimum of 130 g a day. A dietitian can help you adjust.'**
  String get targetsFlagCarbsBelowReference;

  /// No description provided for @targetsFlagCarbsBelowReferenceHidden.
  ///
  /// In en, this message translates to:
  /// **'Carbs are below the usual minimum. A dietitian can help you adjust.'**
  String get targetsFlagCarbsBelowReferenceHidden;

  /// No description provided for @targetsFlagDeficitCapped.
  ///
  /// In en, this message translates to:
  /// **'We\'ve kept the daily change to a gentle amount.'**
  String get targetsFlagDeficitCapped;

  /// No description provided for @targetsFlagFloorApplied.
  ///
  /// In en, this message translates to:
  /// **'We don\'t suggest going below {value} kcal a day. A doctor or dietitian can advise you.'**
  String targetsFlagFloorApplied(String value);

  /// No description provided for @targetsFlagFloorAppliedHidden.
  ///
  /// In en, this message translates to:
  /// **'We don\'t suggest going lower than this. A doctor or dietitian can advise you.'**
  String get targetsFlagFloorAppliedHidden;

  /// No description provided for @targetsFlagFloorLimitsDeficit.
  ///
  /// In en, this message translates to:
  /// **'Your chosen pace isn\'t possible within a safe minimum, so this guide is for staying the same.'**
  String get targetsFlagFloorLimitsDeficit;

  /// No description provided for @targetsFlagGoalWeightReached.
  ///
  /// In en, this message translates to:
  /// **'You\'re at your target weight. The guide is now for staying the same.'**
  String get targetsFlagGoalWeightReached;

  /// No description provided for @targetsFlagOutsideEquationAgeRange.
  ///
  /// In en, this message translates to:
  /// **'This estimate is less certain at your age.'**
  String get targetsFlagOutsideEquationAgeRange;

  /// No description provided for @targetsFlagProteinCapped.
  ///
  /// In en, this message translates to:
  /// **'We\'ve kept protein to a moderate share of your calories.'**
  String get targetsFlagProteinCapped;

  /// No description provided for @targetsFlagRateCapped.
  ///
  /// In en, this message translates to:
  /// **'We\'ve set the pace to the nearest available option.'**
  String get targetsFlagRateCapped;

  /// No description provided for @targetsFlagTaperActive.
  ///
  /// In en, this message translates to:
  /// **'You\'re close to your target, so the pace is easing off.'**
  String get targetsFlagTaperActive;

  /// No description provided for @targetsFlagUnderweightMaintenance.
  ///
  /// In en, this message translates to:
  /// **'We can help you keep a steady weight instead.'**
  String get targetsFlagUnderweightMaintenance;

  /// No description provided for @targetsGValue.
  ///
  /// In en, this message translates to:
  /// **'{value} g'**
  String targetsGValue(String value);

  /// No description provided for @targetsHowActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity factor: {value}'**
  String targetsHowActivity(String value);

  /// No description provided for @targetsHowAdjustment.
  ///
  /// In en, this message translates to:
  /// **'Change for your goal: {value} kcal a day'**
  String targetsHowAdjustment(String value);

  /// No description provided for @targetsHowBmr.
  ///
  /// In en, this message translates to:
  /// **'Estimated energy at rest: {value} kcal'**
  String targetsHowBmr(String value);

  /// No description provided for @targetsHowFloor.
  ///
  /// In en, this message translates to:
  /// **'Lowest we suggest: {value} kcal a day'**
  String targetsHowFloor(String value);

  /// No description provided for @targetsHowMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Estimated energy to stay the same: {value} kcal'**
  String targetsHowMaintenance(String value);

  /// No description provided for @targetsHowProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein: {per_kg} g per kg of your weight ({weight} kg)'**
  String targetsHowProtein(String per_kg, String weight);

  /// No description provided for @targetsHowProteinAdjusted.
  ///
  /// In en, this message translates to:
  /// **'Protein: {per_kg} g per kg of an adjusted weight ({weight} kg)'**
  String targetsHowProteinAdjusted(String per_kg, String weight);

  /// No description provided for @targetsHowProteinLean.
  ///
  /// In en, this message translates to:
  /// **'Protein: {per_kg} g per kg of lean mass ({weight} kg)'**
  String targetsHowProteinLean(String per_kg, String weight);

  /// No description provided for @targetsHowSources.
  ///
  /// In en, this message translates to:
  /// **'Sources and method'**
  String get targetsHowSources;

  /// No description provided for @targetsHowTitle.
  ///
  /// In en, this message translates to:
  /// **'How we got this'**
  String get targetsHowTitle;

  /// No description provided for @targetsHowWeightLatest.
  ///
  /// In en, this message translates to:
  /// **'Weight used: {value} kg (your latest weigh-in)'**
  String targetsHowWeightLatest(String value);

  /// No description provided for @targetsHowWeightTrend.
  ///
  /// In en, this message translates to:
  /// **'Weight used: {value} kg (your trend)'**
  String targetsHowWeightTrend(String value);

  /// No description provided for @targetsIntroBody.
  ///
  /// In en, this message translates to:
  /// **'An estimate to guide you, based on your details. Information, not medical advice.'**
  String get targetsIntroBody;

  /// No description provided for @targetsIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Your daily guide'**
  String get targetsIntroTitle;

  /// No description provided for @targetsKcalValue.
  ///
  /// In en, this message translates to:
  /// **'{value} kcal'**
  String targetsKcalValue(String value);

  /// No description provided for @targetsMinor.
  ///
  /// In en, this message translates to:
  /// **'Daily guides are for adults. You can still log food.'**
  String get targetsMinor;

  /// No description provided for @targetsNeedsBodyData.
  ///
  /// In en, this message translates to:
  /// **'Add {fields} to see a daily guide.'**
  String targetsNeedsBodyData(String fields);

  /// No description provided for @targetsPendingReview.
  ///
  /// In en, this message translates to:
  /// **'Pending clinician review'**
  String get targetsPendingReview;

  /// No description provided for @targetsPregnancyNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get targetsPregnancyNo;

  /// No description provided for @targetsPregnancyPaused.
  ///
  /// In en, this message translates to:
  /// **'Daily guides are paused during pregnancy and breastfeeding. Please ask your doctor about your needs. You can still log food.'**
  String get targetsPregnancyPaused;

  /// No description provided for @targetsPregnancyPreferNot.
  ///
  /// In en, this message translates to:
  /// **'Prefer not to say'**
  String get targetsPregnancyPreferNot;

  /// No description provided for @targetsPregnancyQuestion.
  ///
  /// In en, this message translates to:
  /// **'Are you pregnant or breastfeeding?'**
  String get targetsPregnancyQuestion;

  /// No description provided for @targetsPregnancyYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get targetsPregnancyYes;

  /// No description provided for @targetsProtein.
  ///
  /// In en, this message translates to:
  /// **'Protein'**
  String get targetsProtein;

  /// No description provided for @targetsRateOption.
  ///
  /// In en, this message translates to:
  /// **'About {kg} kg a week ({pct}% of body weight)'**
  String targetsRateOption(String kg, String pct);

  /// No description provided for @targetsRateOptionPct.
  ///
  /// In en, this message translates to:
  /// **'About {pct}% of body weight a week'**
  String targetsRateOptionPct(String pct);

  /// No description provided for @targetsRateTitle.
  ///
  /// In en, this message translates to:
  /// **'Pace'**
  String get targetsRateTitle;

  /// No description provided for @targetsSave.
  ///
  /// In en, this message translates to:
  /// **'Save my daily guide'**
  String get targetsSave;

  /// No description provided for @targetsSetupCta.
  ///
  /// In en, this message translates to:
  /// **'Set up your daily guide'**
  String get targetsSetupCta;

  /// No description provided for @targetsSexReferenceAverage.
  ///
  /// In en, this message translates to:
  /// **'In between'**
  String get targetsSexReferenceAverage;

  /// No description provided for @targetsSexReferenceFemale.
  ///
  /// In en, this message translates to:
  /// **'Female estimate'**
  String get targetsSexReferenceFemale;

  /// No description provided for @targetsSexReferenceMale.
  ///
  /// In en, this message translates to:
  /// **'Male estimate'**
  String get targetsSexReferenceMale;

  /// No description provided for @targetsSexReferenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Which estimate should we use?'**
  String get targetsSexReferenceTitle;

  /// No description provided for @targetsSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip, just log food'**
  String get targetsSkip;

  /// No description provided for @targetsStepAbout.
  ///
  /// In en, this message translates to:
  /// **'About you'**
  String get targetsStepAbout;

  /// No description provided for @targetsStepActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get targetsStepActivity;

  /// No description provided for @targetsStepGoal.
  ///
  /// In en, this message translates to:
  /// **'Your goal'**
  String get targetsStepGoal;

  /// No description provided for @targetsStepGuide.
  ///
  /// In en, this message translates to:
  /// **'Your guide'**
  String get targetsStepGuide;

  /// No description provided for @targetsTargetWeight.
  ///
  /// In en, this message translates to:
  /// **'Target weight (optional)'**
  String get targetsTargetWeight;

  /// No description provided for @targetsTargetWeightTooLow.
  ///
  /// In en, this message translates to:
  /// **'Please choose {min} kg or more.'**
  String targetsTargetWeightTooLow(String min);

  /// No description provided for @targetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your daily guide'**
  String get targetsTitle;

  /// No description provided for @targetsUnderweight.
  ///
  /// In en, this message translates to:
  /// **'We can help you keep a steady weight instead.'**
  String get targetsUnderweight;

  /// No description provided for @targetsUnusualConfirm.
  ///
  /// In en, this message translates to:
  /// **'Please check {fields}. Is this right?'**
  String targetsUnusualConfirm(String fields);

  /// No description provided for @unitAmountHintMl.
  ///
  /// In en, this message translates to:
  /// **'1 {unit} ≈ {amount} ml'**
  String unitAmountHintMl(String amount, String unit);

  /// No description provided for @unitCup.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {cup} other {cups}}'**
  String unitCup(num count);

  /// No description provided for @unitEditGrams.
  ///
  /// In en, this message translates to:
  /// **'Edit grams for this measure'**
  String get unitEditGrams;

  /// No description provided for @unitG.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {g} other {g}}'**
  String unitG(num count);

  /// No description provided for @unitGlass.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {glass} other {glasses}}'**
  String unitGlass(num count);

  /// No description provided for @unitGramsHint.
  ///
  /// In en, this message translates to:
  /// **'1 {unit} ≈ {grams} g'**
  String unitGramsHint(String grams, String unit);

  /// No description provided for @unitKatori.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {katori} other {katoris}}'**
  String unitKatori(num count);

  /// No description provided for @unitKatoriLarge.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {large katori} other {large katoris}}'**
  String unitKatoriLarge(num count);

  /// No description provided for @unitKatoriMedium.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {medium katori} other {medium katoris}}'**
  String unitKatoriMedium(num count);

  /// No description provided for @unitKatoriSmall.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {small katori} other {small katoris}}'**
  String unitKatoriSmall(num count);

  /// No description provided for @unitMl.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {ml} other {ml}}'**
  String unitMl(num count);

  /// No description provided for @unitMlHint.
  ///
  /// In en, this message translates to:
  /// **'{ml} ml'**
  String unitMlHint(String ml);

  /// No description provided for @unitPiece.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {piece} other {pieces}}'**
  String unitPiece(num count);

  /// No description provided for @unitPieceLarge.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {large piece} other {large pieces}}'**
  String unitPieceLarge(num count);

  /// No description provided for @unitPieceMedium.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {medium piece} other {medium pieces}}'**
  String unitPieceMedium(num count);

  /// No description provided for @unitPieceSmall.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {small piece} other {small pieces}}'**
  String unitPieceSmall(num count);

  /// No description provided for @unitResetGrams.
  ///
  /// In en, this message translates to:
  /// **'Use the standard value'**
  String get unitResetGrams;

  /// No description provided for @unitRoti.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {roti} other {rotis}}'**
  String unitRoti(num count);

  /// No description provided for @unitServing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {serving} other {servings}}'**
  String unitServing(num count);

  /// No description provided for @unitSetGrams.
  ///
  /// In en, this message translates to:
  /// **'Set grams for {unit}'**
  String unitSetGrams(String unit);

  /// No description provided for @unitSlice.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {slice} other {slices}}'**
  String unitSlice(num count);

  /// No description provided for @unitTbsp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {tbsp} other {tbsp}}'**
  String unitTbsp(num count);

  /// No description provided for @unitTsp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one {tsp} other {tsp}}'**
  String unitTsp(num count);

  /// No description provided for @unitUnknown.
  ///
  /// In en, this message translates to:
  /// **'We don\'t know the grams for this measure yet. Enter grams, or set your own value.'**
  String get unitUnknown;

  /// No description provided for @unitYourValue.
  ///
  /// In en, this message translates to:
  /// **'Your value'**
  String get unitYourValue;

  /// No description provided for @userTypesChangeLater.
  ///
  /// In en, this message translates to:
  /// **'You can change this in Profile'**
  String get userTypesChangeLater;

  /// No description provided for @userTypesConsentNeeded.
  ///
  /// In en, this message translates to:
  /// **'Saving health details needs your consent to health data processing.'**
  String get userTypesConsentNeeded;

  /// No description provided for @userTypesConsentNote.
  ///
  /// In en, this message translates to:
  /// **'Choosing some of these may offer to add details to your profile. This is saved only if you confirm, and only with your consent to health data processing.'**
  String get userTypesConsentNote;

  /// No description provided for @userTypesContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get userTypesContinue;

  /// No description provided for @userTypesEdit.
  ///
  /// In en, this message translates to:
  /// **'Change your focus'**
  String get userTypesEdit;

  /// No description provided for @userTypesFollowUpAllergyDietAllergensQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which allergies should we check for?'**
  String get userTypesFollowUpAllergyDietAllergensQuestion;

  /// No description provided for @userTypesFollowUpAllergyDietDietQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which diet do you follow?'**
  String get userTypesFollowUpAllergyDietDietQuestion;

  /// No description provided for @userTypesFollowUpEatBetterHint.
  ///
  /// In en, this message translates to:
  /// **'For example palm oil or artificial sweeteners. You can add these now or later.'**
  String get userTypesFollowUpEatBetterHint;

  /// No description provided for @userTypesFollowUpEatBetterQuestion.
  ///
  /// In en, this message translates to:
  /// **'Ingredients you would like us to point out'**
  String get userTypesFollowUpEatBetterQuestion;

  /// No description provided for @userTypesFollowUpFamilyChildren.
  ///
  /// In en, this message translates to:
  /// **'Children'**
  String get userTypesFollowUpFamilyChildren;

  /// No description provided for @userTypesFollowUpFamilyOthers.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get userTypesFollowUpFamilyOthers;

  /// No description provided for @userTypesFollowUpFamilyParents.
  ///
  /// In en, this message translates to:
  /// **'Parents'**
  String get userTypesFollowUpFamilyParents;

  /// No description provided for @userTypesFollowUpFamilyPartner.
  ///
  /// In en, this message translates to:
  /// **'Partner'**
  String get userTypesFollowUpFamilyPartner;

  /// No description provided for @userTypesFollowUpFamilyQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who are you checking food for?'**
  String get userTypesFollowUpFamilyQuestion;

  /// No description provided for @userTypesFollowUpGymBuildMuscle.
  ///
  /// In en, this message translates to:
  /// **'Build muscle'**
  String get userTypesFollowUpGymBuildMuscle;

  /// No description provided for @userTypesFollowUpGymLoseFat.
  ///
  /// In en, this message translates to:
  /// **'Lose fat'**
  String get userTypesFollowUpGymLoseFat;

  /// No description provided for @userTypesFollowUpGymQuestion.
  ///
  /// In en, this message translates to:
  /// **'What is your main goal?'**
  String get userTypesFollowUpGymQuestion;

  /// No description provided for @userTypesFollowUpGymStayFit.
  ///
  /// In en, this message translates to:
  /// **'Stay fit'**
  String get userTypesFollowUpGymStayFit;

  /// No description provided for @userTypesFollowUpHealthConditionQuestion.
  ///
  /// In en, this message translates to:
  /// **'Which of these apply?'**
  String get userTypesFollowUpHealthConditionQuestion;

  /// No description provided for @userTypesMaxReached.
  ///
  /// In en, this message translates to:
  /// **'You can pick up to 3.'**
  String get userTypesMaxReached;

  /// No description provided for @userTypesNotCoveredBody.
  ///
  /// In en, this message translates to:
  /// **'Thyroid, cholesterol, kidney disease and pregnancy are not covered yet, so results do not take them into account.'**
  String get userTypesNotCoveredBody;

  /// No description provided for @userTypesNotCoveredTitle.
  ///
  /// In en, this message translates to:
  /// **'Not covered yet'**
  String get userTypesNotCoveredTitle;

  /// No description provided for @userTypesPickUpTo.
  ///
  /// In en, this message translates to:
  /// **'Pick up to 3'**
  String get userTypesPickUpTo;

  /// No description provided for @userTypesPrefillApply.
  ///
  /// In en, this message translates to:
  /// **'Add to profile'**
  String get userTypesPrefillApply;

  /// No description provided for @userTypesPrefillBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing is added unless you confirm. Information, not medical advice.'**
  String get userTypesPrefillBody;

  /// No description provided for @userTypesPrefillGoalConflict.
  ///
  /// In en, this message translates to:
  /// **'You picked weight loss and gym. Choose one goal for your profile.'**
  String get userTypesPrefillGoalConflict;

  /// No description provided for @userTypesPrefillGoalNeither.
  ///
  /// In en, this message translates to:
  /// **'Neither (keep my current goal)'**
  String get userTypesPrefillGoalNeither;

  /// No description provided for @userTypesPrefillLineAllergens.
  ///
  /// In en, this message translates to:
  /// **'Allergies: {values}'**
  String userTypesPrefillLineAllergens(String values);

  /// No description provided for @userTypesPrefillLineConditions.
  ///
  /// In en, this message translates to:
  /// **'Health conditions: {values}'**
  String userTypesPrefillLineConditions(String values);

  /// No description provided for @userTypesPrefillLineCustomAlerts.
  ///
  /// In en, this message translates to:
  /// **'Ingredient alerts: {values}'**
  String userTypesPrefillLineCustomAlerts(String values);

  /// No description provided for @userTypesPrefillLineDiet.
  ///
  /// In en, this message translates to:
  /// **'Diet: {value}'**
  String userTypesPrefillLineDiet(String value);

  /// No description provided for @userTypesPrefillLineGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal: {value}'**
  String userTypesPrefillLineGoal(String value);

  /// No description provided for @userTypesPrefillNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get userTypesPrefillNotNow;

  /// No description provided for @userTypesPrefillNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing to add.'**
  String get userTypesPrefillNothing;

  /// No description provided for @userTypesPrefillTitle.
  ///
  /// In en, this message translates to:
  /// **'Add these to your profile?'**
  String get userTypesPrefillTitle;

  /// No description provided for @userTypesSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get userTypesSaved;

  /// No description provided for @userTypesSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get userTypesSkip;

  /// No description provided for @userTypesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We arrange the app around what matters to you. Scanning and results stay the same.'**
  String get userTypesSubtitle;

  /// No description provided for @userTypesTileAllergyDietSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check labels for allergens, vegetarian, vegan or Jain'**
  String get userTypesTileAllergyDietSubtitle;

  /// No description provided for @userTypesTileAllergyDietTitle.
  ///
  /// In en, this message translates to:
  /// **'A food allergy or special diet'**
  String get userTypesTileAllergyDietTitle;

  /// No description provided for @userTypesTileEatBetterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Compare products and understand labels'**
  String get userTypesTileEatBetterSubtitle;

  /// No description provided for @userTypesTileEatBetterTitle.
  ///
  /// In en, this message translates to:
  /// **'Just eating better'**
  String get userTypesTileEatBetterTitle;

  /// No description provided for @userTypesTileFamilySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check food for children, parents or everyone at home'**
  String get userTypesTileFamilySubtitle;

  /// No description provided for @userTypesTileFamilyTitle.
  ///
  /// In en, this message translates to:
  /// **'My family'**
  String get userTypesTileFamilyTitle;

  /// No description provided for @userTypesTileGymSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track protein and compare protein products'**
  String get userTypesTileGymSubtitle;

  /// No description provided for @userTypesTileGymTitle.
  ///
  /// In en, this message translates to:
  /// **'Gym and fitness'**
  String get userTypesTileGymTitle;

  /// No description provided for @userTypesTileHealthConditionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Diabetes, prediabetes, PCOS or high blood pressure'**
  String get userTypesTileHealthConditionSubtitle;

  /// No description provided for @userTypesTileHealthConditionTitle.
  ///
  /// In en, this message translates to:
  /// **'A health condition'**
  String get userTypesTileHealthConditionTitle;

  /// No description provided for @userTypesTileWeightLossSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See sugar, salt, calories and protein for what you eat'**
  String get userTypesTileWeightLossSubtitle;

  /// No description provided for @userTypesTileWeightLossTitle.
  ///
  /// In en, this message translates to:
  /// **'Losing weight'**
  String get userTypesTileWeightLossTitle;

  /// No description provided for @userTypesTitle.
  ///
  /// In en, this message translates to:
  /// **'What brings you to SmartNutri?'**
  String get userTypesTitle;

  /// No description provided for @verdictConfidenceNote.
  ///
  /// In en, this message translates to:
  /// **'{reason, select, low_confidence {The label was hard to read, so this result is less certain.} other {Some data is uncertain.}}'**
  String verdictConfidenceNote(String reason);

  /// No description provided for @verdictForMember.
  ///
  /// In en, this message translates to:
  /// **'{status} for {name}'**
  String verdictForMember(String name, String status);

  /// No description provided for @verdictForYou.
  ///
  /// In en, this message translates to:
  /// **'{status} for you'**
  String verdictForYou(String status);

  /// No description provided for @verdictHideReasons.
  ///
  /// In en, this message translates to:
  /// **'Hide reasons'**
  String get verdictHideReasons;

  /// No description provided for @verdictProfileNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'Profile not set up: age, allergies and diet aren\'t checked yet.'**
  String get verdictProfileNotSetUp;

  /// No description provided for @verdictReasonUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Details for this result aren\'t available in this version.'**
  String get verdictReasonUnavailable;

  /// No description provided for @verdictRuleApplied.
  ///
  /// In en, this message translates to:
  /// **'Rule applied: {rule}'**
  String verdictRuleApplied(String rule);

  /// No description provided for @verdictShowAllReasons.
  ///
  /// In en, this message translates to:
  /// **'Show all reasons'**
  String get verdictShowAllReasons;

  /// No description provided for @verdictSpokenAvoid.
  ///
  /// In en, this message translates to:
  /// **'For this member, avoid this product.'**
  String get verdictSpokenAvoid;

  /// No description provided for @verdictSpokenCaution.
  ///
  /// In en, this message translates to:
  /// **'For this member, take care with this product.'**
  String get verdictSpokenCaution;

  /// No description provided for @verdictSpokenOk.
  ///
  /// In en, this message translates to:
  /// **'For this member, this product looks OK.'**
  String get verdictSpokenOk;

  /// No description provided for @verdictSpokenUnknown.
  ///
  /// In en, this message translates to:
  /// **'For this member, the label is unclear, so we can\'t say.'**
  String get verdictSpokenUnknown;

  /// No description provided for @verdictStatusAvoid.
  ///
  /// In en, this message translates to:
  /// **'Avoid'**
  String get verdictStatusAvoid;

  /// No description provided for @verdictStatusCaution.
  ///
  /// In en, this message translates to:
  /// **'Caution'**
  String get verdictStatusCaution;

  /// No description provided for @verdictStatusOk.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get verdictStatusOk;

  /// No description provided for @verdictStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Label unclear'**
  String get verdictStatusUnknown;

  /// No description provided for @voiceAiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice answers are unavailable right now. Please try again later.'**
  String get voiceAiUnavailable;

  /// No description provided for @voiceAnswerTitle.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get voiceAnswerTitle;

  /// No description provided for @voiceButtonHold.
  ///
  /// In en, this message translates to:
  /// **'Hold to ask'**
  String get voiceButtonHold;

  /// No description provided for @voiceButtonHoldFor.
  ///
  /// In en, this message translates to:
  /// **'Hold to ask, {name}'**
  String voiceButtonHoldFor(String name);

  /// No description provided for @voiceButtonTapStart.
  ///
  /// In en, this message translates to:
  /// **'Tap to start asking'**
  String get voiceButtonTapStart;

  /// No description provided for @voiceButtonTapStop.
  ///
  /// In en, this message translates to:
  /// **'Tap to stop and send'**
  String get voiceButtonTapStop;

  /// No description provided for @voiceElapsed.
  ///
  /// In en, this message translates to:
  /// **'{seconds} s of 30 s'**
  String voiceElapsed(String seconds);

  /// No description provided for @voiceHint.
  ///
  /// In en, this message translates to:
  /// **'Hold the button, ask about this product, then let go. Press Space to start and again to send.'**
  String get voiceHint;

  /// No description provided for @voiceMicDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone access is off. Allow it in your settings to ask by voice.'**
  String get voiceMicDenied;

  /// No description provided for @voiceNoMic.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find a microphone on this device.'**
  String get voiceNoMic;

  /// No description provided for @voiceNotUnderstood.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t hear a question. Hold the button and speak clearly.'**
  String get voiceNotUnderstood;

  /// No description provided for @voicePlaying.
  ///
  /// In en, this message translates to:
  /// **'Playing the answer'**
  String get voicePlaying;

  /// No description provided for @voiceRateLimited.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached today\'s voice-question limit.'**
  String get voiceRateLimited;

  /// No description provided for @voiceRecording.
  ///
  /// In en, this message translates to:
  /// **'Listening… release to send'**
  String get voiceRecording;

  /// No description provided for @voiceReplay.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get voiceReplay;

  /// No description provided for @voiceThinking.
  ///
  /// In en, this message translates to:
  /// **'Getting your answer…'**
  String get voiceThinking;

  /// No description provided for @voiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask a question'**
  String get voiceTitle;

  /// No description provided for @voiceTooLong.
  ///
  /// In en, this message translates to:
  /// **'Please keep your question under 30 seconds.'**
  String get voiceTooLong;

  /// No description provided for @voiceUnsupportedBrowser.
  ///
  /// In en, this message translates to:
  /// **'Voice questions don\'t work in this browser. Try the latest Chrome, Edge or Firefox.'**
  String get voiceUnsupportedBrowser;

  /// No description provided for @voiceWordSafe.
  ///
  /// In en, this message translates to:
  /// **'safe'**
  String get voiceWordSafe;

  /// No description provided for @voiceYouAsked.
  ///
  /// In en, this message translates to:
  /// **'You asked: {question}'**
  String voiceYouAsked(String question);

  /// No description provided for @warningBasisMismatch.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t tell whether these values are per 100 g or per serving. Choose which one the pack shows.'**
  String get warningBasisMismatch;

  /// No description provided for @warningCategoryCheck.
  ///
  /// In en, this message translates to:
  /// **'Check that the product type is right, because it changes how the values are read.'**
  String get warningCategoryCheck;

  /// No description provided for @warningCategoryUnknown.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t tell what type of product this is. Choose one.'**
  String get warningCategoryUnknown;

  /// No description provided for @warningColumnMismatch.
  ///
  /// In en, this message translates to:
  /// **'The per 100 g and per-serving values for this nutrient don\'t match the serving size. Check both on the pack.'**
  String get warningColumnMismatch;

  /// No description provided for @warningDecimalShift.
  ///
  /// In en, this message translates to:
  /// **'The decimal point in this value may have been misread. Check it on the pack.'**
  String get warningDecimalShift;

  /// No description provided for @warningDerivedFromServing.
  ///
  /// In en, this message translates to:
  /// **'This value was worked out from the per-serving amount. Check it against the pack.'**
  String get warningDerivedFromServing;

  /// No description provided for @warningEnergyMismatch.
  ///
  /// In en, this message translates to:
  /// **'The energy doesn\'t match the other values. Check it on the pack.'**
  String get warningEnergyMismatch;

  /// No description provided for @warningFatPartsMismatch.
  ///
  /// In en, this message translates to:
  /// **'Saturated and trans fat add up to more than the total fat. Check these values on the pack.'**
  String get warningFatPartsMismatch;

  /// No description provided for @warningImplausibleValue.
  ///
  /// In en, this message translates to:
  /// **'This value looks unusual. Please check it against the pack.'**
  String get warningImplausibleValue;

  /// No description provided for @warningKcalKjMismatch.
  ///
  /// In en, this message translates to:
  /// **'The kcal and kJ values don\'t match each other. Check both on the pack.'**
  String get warningKcalKjMismatch;

  /// No description provided for @warningLowConfidence.
  ///
  /// In en, this message translates to:
  /// **'The label was hard to read. Please check every value against the pack.'**
  String get warningLowConfidence;

  /// No description provided for @warningPer100gMissing.
  ///
  /// In en, this message translates to:
  /// **'The pack\'s per 100 g values weren\'t found. Check the numbers or enter them from the pack.'**
  String get warningPer100gMissing;

  /// No description provided for @warningPerServingIgnored.
  ///
  /// In en, this message translates to:
  /// **'The per-serving values on the pack weren\'t used. Check that the per 100 g values are right.'**
  String get warningPerServingIgnored;

  /// No description provided for @warningSaltSodiumMismatch.
  ///
  /// In en, this message translates to:
  /// **'The salt and sodium values don\'t match each other. Check both on the pack.'**
  String get warningSaltSodiumMismatch;

  /// No description provided for @warningSodiumUnitSuspect.
  ///
  /// In en, this message translates to:
  /// **'The sodium looks too low for this product. Check whether the pack prints it in mg or g, and choose that unit.'**
  String get warningSodiumUnitSuspect;

  /// No description provided for @warningUnitUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'The unit for this value wasn\'t clear. Choose mg or g as printed.'**
  String get warningUnitUnconfirmed;

  /// No description provided for @warningUnreadableField.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t read this value. Enter it from the pack, or leave it blank.'**
  String get warningUnreadableField;

  /// No description provided for @warningUpperBound.
  ///
  /// In en, this message translates to:
  /// **'The pack says \'less than\' this amount. Confirm it if that\'s right.'**
  String get warningUpperBound;

  /// No description provided for @weightAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a weigh-in'**
  String get weightAdd;

  /// No description provided for @weightCheckEntry.
  ///
  /// In en, this message translates to:
  /// **'Check this weigh-in'**
  String get weightCheckEntry;

  /// No description provided for @weightConfirmUnusual.
  ///
  /// In en, this message translates to:
  /// **'This is quite different from your last weigh-in ({previous} kg). Save anyway?'**
  String weightConfirmUnusual(String previous);

  /// No description provided for @weightConfirmUnusualHidden.
  ///
  /// In en, this message translates to:
  /// **'This is quite different from your last weigh-in. Save anyway?'**
  String get weightConfirmUnusualHidden;

  /// No description provided for @weightConsent.
  ///
  /// In en, this message translates to:
  /// **'To keep a weight log, allow SmartNutri to use your health details.'**
  String get weightConsent;

  /// No description provided for @weightDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get weightDate;

  /// No description provided for @weightDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete weigh-in'**
  String get weightDelete;

  /// No description provided for @weightDeleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete all weigh-ins'**
  String get weightDeleteAll;

  /// No description provided for @weightDeleteAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete all your weigh-ins? This can\'t be undone. The weight in your profile stays as it is.'**
  String get weightDeleteAllConfirm;

  /// No description provided for @weightDeleteAllDone.
  ///
  /// In en, this message translates to:
  /// **'All weigh-ins deleted'**
  String get weightDeleteAllDone;

  /// No description provided for @weightDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this weigh-in?'**
  String get weightDeleteConfirm;

  /// No description provided for @weightEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit weigh-in'**
  String get weightEdit;

  /// No description provided for @weightEmpty.
  ///
  /// In en, this message translates to:
  /// **'No weigh-ins yet'**
  String get weightEmpty;

  /// No description provided for @weightKgValue.
  ///
  /// In en, this message translates to:
  /// **'{value} kg'**
  String weightKgValue(String value);

  /// No description provided for @weightNoProjectionMovingAway.
  ///
  /// In en, this message translates to:
  /// **'Your trend isn\'t heading toward your target right now.'**
  String get weightNoProjectionMovingAway;

  /// No description provided for @weightNoProjectionNoTarget.
  ///
  /// In en, this message translates to:
  /// **'Set a target weight to see a projection.'**
  String get weightNoProjectionNoTarget;

  /// No description provided for @weightNoProjectionReached.
  ///
  /// In en, this message translates to:
  /// **'You\'re at your target weight.'**
  String get weightNoProjectionReached;

  /// No description provided for @weightNoProjectionTooFar.
  ///
  /// In en, this message translates to:
  /// **'At this pace the target is more than a year away.'**
  String get weightNoProjectionTooFar;

  /// No description provided for @weightNoProjectionTooFewWeighIns.
  ///
  /// In en, this message translates to:
  /// **'Add a few more weigh-ins over a couple of weeks to see a projection.'**
  String get weightNoProjectionTooFewWeighIns;

  /// No description provided for @weightOutlier.
  ///
  /// In en, this message translates to:
  /// **'Left out of the trend'**
  String get weightOutlier;

  /// No description provided for @weightProjection.
  ///
  /// In en, this message translates to:
  /// **'At this pace you\'d reach {target} kg around {date}.'**
  String weightProjection(String date, String target);

  /// No description provided for @weightRange30.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get weightRange30;

  /// No description provided for @weightRange365.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get weightRange365;

  /// No description provided for @weightRange90.
  ///
  /// In en, this message translates to:
  /// **'90 days'**
  String get weightRange90;

  /// No description provided for @weightRapidLoss.
  ///
  /// In en, this message translates to:
  /// **'Your weight is going down faster than {pct}% a week. A slower pace is usually easier to keep up.'**
  String weightRapidLoss(String pct);

  /// No description provided for @weightRapidLossHidden.
  ///
  /// In en, this message translates to:
  /// **'Your weight is going down quickly. A slower pace is usually easier to keep up.'**
  String get weightRapidLossHidden;

  /// No description provided for @weightSaveAnyway.
  ///
  /// In en, this message translates to:
  /// **'Save anyway'**
  String get weightSaveAnyway;

  /// No description provided for @weightTipSameTime.
  ///
  /// In en, this message translates to:
  /// **'Same time of day, for example after waking.'**
  String get weightTipSameTime;

  /// No description provided for @weightTitle.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get weightTitle;

  /// No description provided for @weightTrend.
  ///
  /// In en, this message translates to:
  /// **'Trend'**
  String get weightTrend;

  /// No description provided for @weightWeeklyRate.
  ///
  /// In en, this message translates to:
  /// **'About {kg} kg a week ({pct}% of body weight)'**
  String weightWeeklyRate(String kg, String pct);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi', 'mr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'mr':
      return AppLocalizationsMr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
