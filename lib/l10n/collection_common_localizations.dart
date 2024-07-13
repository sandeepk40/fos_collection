import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'collection_common_localizations_en.dart';

/// Callers can lookup localized strings with an instance of CollectionCommonLocalizations
/// returned by `CollectionCommonLocalizations.of(context)`.
///
/// Applications need to include `CollectionCommonLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/collection_common_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CollectionCommonLocalizations.localizationsDelegates,
///   supportedLocales: CollectionCommonLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the CollectionCommonLocalizations.supportedLocales
/// property.
abstract class CollectionCommonLocalizations {
  CollectionCommonLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CollectionCommonLocalizations of(BuildContext context) {
    return Localizations.of<CollectionCommonLocalizations>(context, CollectionCommonLocalizations)!;
  }

  static const LocalizationsDelegate<CollectionCommonLocalizations> delegate = _CollectionCommonLocalizationsDelegate();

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

  /// No description provided for @noInternetConnectionMessage.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get noInternetConnectionMessage;

  /// No description provided for @homeBottomBarText.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeBottomBarText;

  /// No description provided for @ptpMomBottomBarText.
  ///
  /// In en, this message translates to:
  /// **'PTP/MOM'**
  String get ptpMomBottomBarText;

  /// No description provided for @paymentBottomBarText.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get paymentBottomBarText;

  /// No description provided for @depositionBottomBarText.
  ///
  /// In en, this message translates to:
  /// **'Deposition'**
  String get depositionBottomBarText;

  /// No description provided for @moreBottomBarText.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreBottomBarText;

  /// No description provided for @offlineMessage.
  ///
  /// In en, this message translates to:
  /// **'Currently you are in an Offline Mode.'**
  String get offlineMessage;

  /// No description provided for @lastSyncOnText.
  ///
  /// In en, this message translates to:
  /// **'Last Sync on'**
  String get lastSyncOnText;

  /// No description provided for @hpaText.
  ///
  /// In en, this message translates to:
  /// **'HPA'**
  String get hpaText;

  /// No description provided for @quickUtilitiesText.
  ///
  /// In en, this message translates to:
  /// **'Quick Utilities'**
  String get quickUtilitiesText;

  /// No description provided for @raiseATicketText.
  ///
  /// In en, this message translates to:
  /// **'Raise a Ticket'**
  String get raiseATicketText;

  /// No description provided for @failureText.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong !...'**
  String get failureText;

  /// No description provided for @receiptNumberText.
  ///
  /// In en, this message translates to:
  /// **'Receipt no.'**
  String get receiptNumberText;

  /// No description provided for @modeText.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get modeText;

  /// No description provided for @selectAContactText.
  ///
  /// In en, this message translates to:
  /// **'Select one contact number'**
  String get selectAContactText;

  /// No description provided for @recordPTPOrMOMText.
  ///
  /// In en, this message translates to:
  /// **'Record PTP/MOM'**
  String get recordPTPOrMOMText;

  /// No description provided for @noRecordFoundText.
  ///
  /// In en, this message translates to:
  /// **'No record found'**
  String get noRecordFoundText;

  /// No description provided for @noMatchingRecordFoundText.
  ///
  /// In en, this message translates to:
  /// **'No matching record found'**
  String get noMatchingRecordFoundText;

  /// No description provided for @utilitiesText.
  ///
  /// In en, this message translates to:
  /// **'Utilities'**
  String get utilitiesText;

  /// No description provided for @collectionDashboardText.
  ///
  /// In en, this message translates to:
  /// **'Collection Dashboard'**
  String get collectionDashboardText;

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

  /// No description provided for @myCalenderText.
  ///
  /// In en, this message translates to:
  /// **'My Calender'**
  String get myCalenderText;

  /// No description provided for @chooseAddressText.
  ///
  /// In en, this message translates to:
  /// **'Choose Address'**
  String get chooseAddressText;

  /// No description provided for @showingAllAddressDetailsText.
  ///
  /// In en, this message translates to:
  /// **'Showing all address details'**
  String get showingAllAddressDetailsText;

  /// No description provided for @addNewAddressText.
  ///
  /// In en, this message translates to:
  /// **'Add new address'**
  String get addNewAddressText;

  /// No description provided for @helpdeskText.
  ///
  /// In en, this message translates to:
  /// **'Helpdesk'**
  String get helpdeskText;

  /// No description provided for @uploadDebugText.
  ///
  /// In en, this message translates to:
  /// **'Upload Debug'**
  String get uploadDebugText;

  /// No description provided for @logoutText.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logoutText;

  /// No description provided for @searchFieldHintTextText.
  ///
  /// In en, this message translates to:
  /// **'Search using HPA & Vehicle no.'**
  String get searchFieldHintTextText;

  /// No description provided for @localSearchFieldHintText.
  ///
  /// In en, this message translates to:
  /// **'Enter HPA/Vehicle no.'**
  String get localSearchFieldHintText;

  /// No description provided for @globalSearchFieldHintText.
  ///
  /// In en, this message translates to:
  /// **'Enter HPA/ Vehicle no.'**
  String get globalSearchFieldHintText;

  /// No description provided for @allocatedAccountSearchResultText1Text.
  ///
  /// In en, this message translates to:
  /// **'results'**
  String get allocatedAccountSearchResultText1Text;

  /// No description provided for @allocatedAccountSearchResultText2Text.
  ///
  /// In en, this message translates to:
  /// **'found for'**
  String get allocatedAccountSearchResultText2Text;

  /// No description provided for @mobileNo.
  ///
  /// In en, this message translates to:
  /// **'Mobile no.'**
  String get mobileNo;

  /// No description provided for @submitText.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitText;

  /// No description provided for @amountText.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountText;

  /// No description provided for @currentlyYouAreInOfflineModeText.
  ///
  /// In en, this message translates to:
  /// **'Currently you are in an Offline Mode.'**
  String get currentlyYouAreInOfflineModeText;

  /// No description provided for @dataWillBeUploadedWhenYouAreOnlineText.
  ///
  /// In en, this message translates to:
  /// **'Data will be uploaded when you\'re online'**
  String get dataWillBeUploadedWhenYouAreOnlineText;

  /// No description provided for @locationPermissionPermanentlyDeniedText.
  ///
  /// In en, this message translates to:
  /// **'Location permissions are permanently denied, we cannot request permissions.'**
  String get locationPermissionPermanentlyDeniedText;

  /// No description provided for @agentMobileNumberNotFoundText.
  ///
  /// In en, this message translates to:
  /// **'Agent mobile number is not found. Please check.'**
  String get agentMobileNumberNotFoundText;

  /// No description provided for @noContactDetailFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'No contact details found for this account'**
  String get noContactDetailFoundMessage;

  /// No description provided for @backButtonLabelText.
  ///
  /// In en, this message translates to:
  /// **'backButton'**
  String get backButtonLabelText;

  /// No description provided for @captureAdditionalImagesText.
  ///
  /// In en, this message translates to:
  /// **'Capture additional images'**
  String get captureAdditionalImagesText;

  /// No description provided for @notificationText.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationText;

  /// No description provided for @settingText.
  ///
  /// In en, this message translates to:
  /// **'Setting'**
  String get settingText;

  /// No description provided for @pleaseConnectToMobileDataText.
  ///
  /// In en, this message translates to:
  /// **'Please connect to mobile data to continue using the app'**
  String get pleaseConnectToMobileDataText;

  /// No description provided for @pleaseEnableGPSText.
  ///
  /// In en, this message translates to:
  /// **'Please enable GPS to continue using the app'**
  String get pleaseEnableGPSText;

  /// No description provided for @pleaseEnableAutomaticDateAndTimeText.
  ///
  /// In en, this message translates to:
  /// **'Please enable automatic date and time to continue using the app'**
  String get pleaseEnableAutomaticDateAndTimeText;

  /// No description provided for @outboundSynchronizationStarted.
  ///
  /// In en, this message translates to:
  /// **'Outbound synchronization started'**
  String get outboundSynchronizationStarted;

  /// No description provided for @outboundSynchronizationInProgress.
  ///
  /// In en, this message translates to:
  /// **'Outbound synchronization is in progress...'**
  String get outboundSynchronizationInProgress;

  /// No description provided for @outboundSynchronizationFinished.
  ///
  /// In en, this message translates to:
  /// **'Outbound synchronization finished'**
  String get outboundSynchronizationFinished;

  /// No description provided for @outboundSynchronizationFailed.
  ///
  /// In en, this message translates to:
  /// **'Outbound synchronization failed'**
  String get outboundSynchronizationFailed;

  /// No description provided for @debugSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Log information uploaded successfully'**
  String get debugSuccessTitle;

  /// No description provided for @debugSuccessSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Issue will be resolved shortly'**
  String get debugSuccessSubTitle;

  /// No description provided for @noLogFound.
  ///
  /// In en, this message translates to:
  /// **'No debug log is found !'**
  String get noLogFound;

  /// No description provided for @uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get uploading;

  /// No description provided for @modeOfTravel.
  ///
  /// In en, this message translates to:
  /// **'Mode of Travel'**
  String get modeOfTravel;

  /// No description provided for @visitPurpose.
  ///
  /// In en, this message translates to:
  /// **'Visit Purpose'**
  String get visitPurpose;

  /// No description provided for @applicationId.
  ///
  /// In en, this message translates to:
  /// **'Application ID'**
  String get applicationId;

  /// No description provided for @enterApplicationId.
  ///
  /// In en, this message translates to:
  /// **'Enter Application ID'**
  String get enterApplicationId;

  /// No description provided for @thisFieldIsRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get thisFieldIsRequired;

  /// No description provided for @customerName.
  ///
  /// In en, this message translates to:
  /// **'Customer Name'**
  String get customerName;

  /// No description provided for @enterCustomerName.
  ///
  /// In en, this message translates to:
  /// **'Enter Customer Name'**
  String get enterCustomerName;

  /// No description provided for @purpose.
  ///
  /// In en, this message translates to:
  /// **'Purpose'**
  String get purpose;

  /// No description provided for @subPurpose.
  ///
  /// In en, this message translates to:
  /// **'Sub Purpose'**
  String get subPurpose;

  /// No description provided for @pleaseWait.
  ///
  /// In en, this message translates to:
  /// **'Please Wait'**
  String get pleaseWait;

  /// No description provided for @submittedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Submitted Successfully'**
  String get submittedSuccessfully;

  /// No description provided for @technicalError.
  ///
  /// In en, this message translates to:
  /// **'Technical Error'**
  String get technicalError;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @claims.
  ///
  /// In en, this message translates to:
  /// **'Claims'**
  String get claims;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @facingSomeTechnicalIssue.
  ///
  /// In en, this message translates to:
  /// **'Facing Some Technical Issue'**
  String get facingSomeTechnicalIssue;
}

class _CollectionCommonLocalizationsDelegate extends LocalizationsDelegate<CollectionCommonLocalizations> {
  const _CollectionCommonLocalizationsDelegate();

  @override
  Future<CollectionCommonLocalizations> load(Locale locale) {
    return SynchronousFuture<CollectionCommonLocalizations>(lookupCollectionCommonLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CollectionCommonLocalizationsDelegate old) => false;
}

CollectionCommonLocalizations lookupCollectionCommonLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return CollectionCommonLocalizationsEn();
  }

  throw FlutterError(
    'CollectionCommonLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
