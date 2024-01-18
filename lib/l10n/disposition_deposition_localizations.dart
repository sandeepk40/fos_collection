import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'disposition_deposition_localizations_en.dart';

/// Callers can lookup localized strings with an instance of DispositionAndDepositionLocalizations
/// returned by `DispositionAndDepositionLocalizations.of(context)`.
///
/// Applications need to include `DispositionAndDepositionLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/disposition_deposition_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: DispositionAndDepositionLocalizations.localizationsDelegates,
///   supportedLocales: DispositionAndDepositionLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the DispositionAndDepositionLocalizations.supportedLocales
/// property.
abstract class DispositionAndDepositionLocalizations {
  DispositionAndDepositionLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static DispositionAndDepositionLocalizations of(BuildContext context) {
    return Localizations.of<DispositionAndDepositionLocalizations>(context, DispositionAndDepositionLocalizations)!;
  }

  static const LocalizationsDelegate<DispositionAndDepositionLocalizations> delegate = _DispositionAndDepositionLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en')
  ];

  /// No description provided for @ptpRecordedSuccessfullyMessage.
  ///
  /// In en, this message translates to:
  /// **'PTP recorded successfully.'**
  String get ptpRecordedSuccessfullyMessage;

  /// No description provided for @configCollectionsDataStorageFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'Config CollectionsData Storage Failure'**
  String get configCollectionsDataStorageFailureMessage;

  /// No description provided for @dispositionStorageFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'Disposition Storage Failure'**
  String get dispositionStorageFailureMessage;

  /// No description provided for @myListOfAccountsText.
  ///
  /// In en, this message translates to:
  /// **'My list of accounts'**
  String get myListOfAccountsText;

  /// No description provided for @feTrackingText.
  ///
  /// In en, this message translates to:
  /// **'FE Tracking'**
  String get feTrackingText;

  /// No description provided for @myCalendarText.
  ///
  /// In en, this message translates to:
  /// **'My Calender'**
  String get myCalendarText;

  /// No description provided for @addNewAddressText.
  ///
  /// In en, this message translates to:
  /// **'Add new address'**
  String get addNewAddressText;

  /// No description provided for @addContactNumberText.
  ///
  /// In en, this message translates to:
  /// **'Add contact number'**
  String get addContactNumberText;

  /// No description provided for @selectHPAText.
  ///
  /// In en, this message translates to:
  /// **'Select HPA'**
  String get selectHPAText;

  /// No description provided for @showingAllAddressDetailsText.
  ///
  /// In en, this message translates to:
  /// **'Showing all address details'**
  String get showingAllAddressDetailsText;

  /// No description provided for @selectImageSourceText.
  ///
  /// In en, this message translates to:
  /// **'Select image source'**
  String get selectImageSourceText;

  /// No description provided for @chooseAddressText.
  ///
  /// In en, this message translates to:
  /// **'Choose Address'**
  String get chooseAddressText;

  /// No description provided for @wrongContactNumberText.
  ///
  /// In en, this message translates to:
  /// **'Wrong contact no.'**
  String get wrongContactNumberText;

  /// No description provided for @subtitleText.
  ///
  /// In en, this message translates to:
  /// **'Subtitle Text'**
  String get subtitleText;

  /// No description provided for @captureAdditionalVehicleImagesText.
  ///
  /// In en, this message translates to:
  /// **'Capture Additional Vehicle images'**
  String get captureAdditionalVehicleImagesText;

  /// No description provided for @captureAdditionalImagesText.
  ///
  /// In en, this message translates to:
  /// **'Capture additional images'**
  String get captureAdditionalImagesText;

  /// No description provided for @youCanUploadMax4ImagesText.
  ///
  /// In en, this message translates to:
  /// **'You can upload max 4 images.'**
  String get youCanUploadMax4ImagesText;

  /// No description provided for @vehicleTooltipText.
  ///
  /// In en, this message translates to:
  /// **'Capture vehicle for all 4 sides \n(Front, back and both sides)'**
  String get vehicleTooltipText;

  /// No description provided for @addText.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addText;

  /// No description provided for @selectPTPDateText.
  ///
  /// In en, this message translates to:
  /// **'Select PTP date'**
  String get selectPTPDateText;

  /// No description provided for @selectFollowUpDateText.
  ///
  /// In en, this message translates to:
  /// **'Select follow up date'**
  String get selectFollowUpDateText;
}

class _DispositionAndDepositionLocalizationsDelegate extends LocalizationsDelegate<DispositionAndDepositionLocalizations> {
  const _DispositionAndDepositionLocalizationsDelegate();

  @override
  Future<DispositionAndDepositionLocalizations> load(Locale locale) {
    return SynchronousFuture<DispositionAndDepositionLocalizations>(lookupDispositionAndDepositionLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_DispositionAndDepositionLocalizationsDelegate old) => false;
}

DispositionAndDepositionLocalizations lookupDispositionAndDepositionLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return DispositionAndDepositionLocalizationsEn();
  }

  throw FlutterError(
    'DispositionAndDepositionLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
