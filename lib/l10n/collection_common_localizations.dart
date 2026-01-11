import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'collection_common_localizations_en.dart';

// ignore_for_file: type=lint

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
  CollectionCommonLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CollectionCommonLocalizations of(BuildContext context) {
    return Localizations.of<CollectionCommonLocalizations>(
        context, CollectionCommonLocalizations)!;
  }

  static const LocalizationsDelegate<CollectionCommonLocalizations> delegate =
      _CollectionCommonLocalizationsDelegate();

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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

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
  /// **'Quick utilities'**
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
  /// **'Enter HPA/Veh no/Cust Name'**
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

  /// No description provided for @myCalendar.
  ///
  /// In en, this message translates to:
  /// **'My Calendar'**
  String get myCalendar;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get week;

  /// No description provided for @lowActivityToday.
  ///
  /// In en, this message translates to:
  /// **'Low activity today'**
  String get lowActivityToday;

  /// No description provided for @highActivityToday.
  ///
  /// In en, this message translates to:
  /// **'High activity today'**
  String get highActivityToday;

  /// No description provided for @mediumActivityToday.
  ///
  /// In en, this message translates to:
  /// **'Medium activity today'**
  String get mediumActivityToday;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @ptp.
  ///
  /// In en, this message translates to:
  /// **'PTP'**
  String get ptp;

  /// No description provided for @cycleDue.
  ///
  /// In en, this message translates to:
  /// **'Cycle Due'**
  String get cycleDue;

  /// No description provided for @followUp.
  ///
  /// In en, this message translates to:
  /// **'Follow up'**
  String get followUp;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get uploading;

  /// No description provided for @performance.
  ///
  /// In en, this message translates to:
  /// **'Performance'**
  String get performance;

  /// No description provided for @collectEfficiency.
  ///
  /// In en, this message translates to:
  /// **'Collection efficiency'**
  String get collectEfficiency;

  /// No description provided for @cdEfficiency.
  ///
  /// In en, this message translates to:
  /// **'CD efficiency'**
  String get cdEfficiency;

  /// No description provided for @forwardFlow.
  ///
  /// In en, this message translates to:
  /// **'Forward flow'**
  String get forwardFlow;

  /// No description provided for @thirtyPlusSixMOB.
  ///
  /// In en, this message translates to:
  /// **'30+6 MOB'**
  String get thirtyPlusSixMOB;

  /// No description provided for @ageing1FF.
  ///
  /// In en, this message translates to:
  /// **'Ageing 1 FF'**
  String get ageing1FF;

  /// No description provided for @pnPaCountResolution.
  ///
  /// In en, this message translates to:
  /// **'PNPA count resolution'**
  String get pnPaCountResolution;

  /// No description provided for @nilODToLiveCases.
  ///
  /// In en, this message translates to:
  /// **'Nil OD to Live cases'**
  String get nilODToLiveCases;

  /// No description provided for @incentiveThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Incentive this month'**
  String get incentiveThisMonth;

  /// No description provided for @collected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get collected;

  /// No description provided for @bdBooked.
  ///
  /// In en, this message translates to:
  /// **'BD Booked'**
  String get bdBooked;

  /// No description provided for @collectionSummary.
  ///
  /// In en, this message translates to:
  /// **'Collection summary'**
  String get collectionSummary;

  /// No description provided for @totalCollections.
  ///
  /// In en, this message translates to:
  /// **'Total collections'**
  String get totalCollections;

  /// No description provided for @cashDDCheque.
  ///
  /// In en, this message translates to:
  /// **'Cash/DD/Cheque'**
  String get cashDDCheque;

  /// No description provided for @digitalPayments.
  ///
  /// In en, this message translates to:
  /// **'Digital payments'**
  String get digitalPayments;

  /// No description provided for @cashInHand.
  ///
  /// In en, this message translates to:
  /// **'Cash in hand'**
  String get cashInHand;

  /// No description provided for @activityDetails.
  ///
  /// In en, this message translates to:
  /// **'Activity details'**
  String get activityDetails;

  /// No description provided for @noOfCustomersContacted.
  ///
  /// In en, this message translates to:
  /// **'No. of customers contacted'**
  String get noOfCustomersContacted;

  /// No description provided for @noOfVisits.
  ///
  /// In en, this message translates to:
  /// **'No. of visits'**
  String get noOfVisits;

  /// No description provided for @noOfReceiptsIssued.
  ///
  /// In en, this message translates to:
  /// **'No. of receipts issued'**
  String get noOfReceiptsIssued;

  /// No description provided for @noOfPTPsTaken.
  ///
  /// In en, this message translates to:
  /// **'No. of PTPs taken'**
  String get noOfPTPsTaken;

  /// No description provided for @noOfBrokenPTPvsDue.
  ///
  /// In en, this message translates to:
  /// **'No. of broken PTP vs. due'**
  String get noOfBrokenPTPvsDue;

  /// No description provided for @ftdText.
  ///
  /// In en, this message translates to:
  /// **'FTD'**
  String get ftdText;

  /// No description provided for @mtdText.
  ///
  /// In en, this message translates to:
  /// **'MTD'**
  String get mtdText;

  /// No description provided for @myTasks.
  ///
  /// In en, this message translates to:
  /// **'My tasks'**
  String get myTasks;

  /// No description provided for @casesToday.
  ///
  /// In en, this message translates to:
  /// **'Cases today'**
  String get casesToday;

  /// No description provided for @cashTobeDeposited.
  ///
  /// In en, this message translates to:
  /// **'Cash to be deposited'**
  String get cashTobeDeposited;

  /// No description provided for @stage3Contracts.
  ///
  /// In en, this message translates to:
  /// **'Stage 3 contracts'**
  String get stage3Contracts;

  /// No description provided for @thirtyPlus6mobContracts.
  ///
  /// In en, this message translates to:
  /// **'30+6 MOB contracts'**
  String get thirtyPlus6mobContracts;

  /// No description provided for @ffContracts.
  ///
  /// In en, this message translates to:
  /// **'FF contracts'**
  String get ffContracts;

  /// No description provided for @threeBrokenPtp.
  ///
  /// In en, this message translates to:
  /// **'3 Broken PTP'**
  String get threeBrokenPtp;

  /// No description provided for @lastCurrentMonthUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Last+current month unpaid'**
  String get lastCurrentMonthUnpaid;

  /// No description provided for @ageing3FF.
  ///
  /// In en, this message translates to:
  /// **'Ageing 3 FF'**
  String get ageing3FF;

  /// No description provided for @ageing2FF.
  ///
  /// In en, this message translates to:
  /// **'Ageing 2 FF'**
  String get ageing2FF;

  /// No description provided for @unpaidCCCases.
  ///
  /// In en, this message translates to:
  /// **'Unpaid CC cases'**
  String get unpaidCCCases;

  /// No description provided for @ageing4to12FF.
  ///
  /// In en, this message translates to:
  /// **'Ageing 4-12 FF'**
  String get ageing4to12FF;

  /// No description provided for @repoStock.
  ///
  /// In en, this message translates to:
  /// **'Repo stock'**
  String get repoStock;

  /// No description provided for @undefined.
  ///
  /// In en, this message translates to:
  /// **'Undefined'**
  String get undefined;

  /// No description provided for @couldNotLaunch.
  ///
  /// In en, this message translates to:
  /// **'Could not launch'**
  String get couldNotLaunch;

  /// No description provided for @suggestedRoutePlan.
  ///
  /// In en, this message translates to:
  /// **'Suggested route plan'**
  String get suggestedRoutePlan;

  /// No description provided for @fiAssigned.
  ///
  /// In en, this message translates to:
  /// **'FI Assigned'**
  String get fiAssigned;

  /// No description provided for @contentLibrary.
  ///
  /// In en, this message translates to:
  /// **'Content Library'**
  String get contentLibrary;

  /// No description provided for @referToWin.
  ///
  /// In en, this message translates to:
  /// **'Refer to Win'**
  String get referToWin;

  /// No description provided for @quickLink.
  ///
  /// In en, this message translates to:
  /// **'Quick Links'**
  String get quickLink;

  /// No description provided for @parameters.
  ///
  /// In en, this message translates to:
  /// **'Parameters'**
  String get parameters;

  /// No description provided for @noOfCases.
  ///
  /// In en, this message translates to:
  /// **'No of cases'**
  String get noOfCases;

  /// No description provided for @percentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get percentage;

  /// No description provided for @rollRateTitle.
  ///
  /// In en, this message translates to:
  /// **'Roll Rate'**
  String get rollRateTitle;

  /// No description provided for @totalNoOfContracts.
  ///
  /// In en, this message translates to:
  /// **'Total no. of contracts'**
  String get totalNoOfContracts;

  /// No description provided for @rollRate.
  ///
  /// In en, this message translates to:
  /// **'Roll rate'**
  String get rollRate;

  /// No description provided for @myCalender.
  ///
  /// In en, this message translates to:
  /// **'My calender'**
  String get myCalender;

  /// No description provided for @dayWiseSummary.
  ///
  /// In en, this message translates to:
  /// **'Day-wise Summary'**
  String get dayWiseSummary;

  /// No description provided for @noNotificationMessage.
  ///
  /// In en, this message translates to:
  /// **'No Notification Found for User'**
  String get noNotificationMessage;

  /// No description provided for @newAllocatedAccountCaseNotificationHeader.
  ///
  /// In en, this message translates to:
  /// **'New cases have been allocated to you.'**
  String get newAllocatedAccountCaseNotificationHeader;

  /// No description provided for @newCCCaseNotificationHeader.
  ///
  /// In en, this message translates to:
  /// **'Call Center has referred cases to you.'**
  String get newCCCaseNotificationHeader;

  /// No description provided for @receiptWithErrorNotificationHeader.
  ///
  /// In en, this message translates to:
  /// **'Error reported on receipt but not actioned.'**
  String get receiptWithErrorNotificationHeader;

  /// No description provided for @newAllocatedAccountCaseNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'new cases have been allocated to you.'**
  String get newAllocatedAccountCaseNotificationBody;

  /// No description provided for @ccNotificationBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Call Center has referred'**
  String get ccNotificationBodyPrefix;

  /// No description provided for @ccNotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'new cases to you that require your action.'**
  String get ccNotificationBodySuffix;

  /// No description provided for @receiptErrorNotificationBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Kindly resolve the error on receipt number'**
  String get receiptErrorNotificationBodyPrefix;

  /// No description provided for @receiptErrorNotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'by visiting the branch. This is pending for last'**
  String get receiptErrorNotificationBodySuffix;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @myTeamsActivity.
  ///
  /// In en, this message translates to:
  /// **'My team\'s activity'**
  String get myTeamsActivity;

  /// No description provided for @feTracking.
  ///
  /// In en, this message translates to:
  /// **'FE Tracking'**
  String get feTracking;

  /// No description provided for @threePlusBrokenPtp.
  ///
  /// In en, this message translates to:
  /// **'3+ broken PTPs'**
  String get threePlusBrokenPtp;

  /// No description provided for @employeesLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'Employees logged In'**
  String get employeesLoggedIn;

  /// No description provided for @collectionsDashboardText.
  ///
  /// In en, this message translates to:
  /// **'Collections Dashboard'**
  String get collectionsDashboardText;

  /// No description provided for @accessDisabled.
  ///
  /// In en, this message translates to:
  /// **'Access Disabled'**
  String get accessDisabled;

  /// No description provided for @youUsedApplicationInOfflineModeBeyondLimit.
  ///
  /// In en, this message translates to:
  /// **'You used the application in offline mode beyond allowed duration.\nPlease contact helpdesk'**
  String get youUsedApplicationInOfflineModeBeyondLimit;

  /// No description provided for @myTeamsActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'My Team\'s Activity'**
  String get myTeamsActivityTitle;

  /// No description provided for @collectionTableTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get collectionTableTotal;

  /// No description provided for @collectionTableFieldsName.
  ///
  /// In en, this message translates to:
  /// **'Executive \n (Total no. of contracts)'**
  String get collectionTableFieldsName;

  /// No description provided for @collectionTableNoData.
  ///
  /// In en, this message translates to:
  /// **'-'**
  String get collectionTableNoData;

  /// No description provided for @collectionTableYes.
  ///
  /// In en, this message translates to:
  /// **'YES'**
  String get collectionTableYes;

  /// No description provided for @collectionTableNo.
  ///
  /// In en, this message translates to:
  /// **'-'**
  String get collectionTableNo;

  /// No description provided for @customersCannotPay.
  ///
  /// In en, this message translates to:
  /// **'No. of customers that cannot pay'**
  String get customersCannotPay;

  /// No description provided for @customersWillNotPay.
  ///
  /// In en, this message translates to:
  /// **'No. of customers that will not pay'**
  String get customersWillNotPay;

  /// No description provided for @customersNonContactable.
  ///
  /// In en, this message translates to:
  /// **'No. of customers non-contactable'**
  String get customersNonContactable;

  /// No description provided for @captureYourLocation.
  ///
  /// In en, this message translates to:
  /// **'Capture your location'**
  String get captureYourLocation;

  /// No description provided for @locateOnMap.
  ///
  /// In en, this message translates to:
  /// **'Locate on map'**
  String get locateOnMap;

  /// No description provided for @addressLine1.
  ///
  /// In en, this message translates to:
  /// **'Address Line 1'**
  String get addressLine1;

  /// No description provided for @addressLine2.
  ///
  /// In en, this message translates to:
  /// **'Address Line 2'**
  String get addressLine2;

  /// No description provided for @addressLine3.
  ///
  /// In en, this message translates to:
  /// **'Address Line 3'**
  String get addressLine3;

  /// No description provided for @pinCode.
  ///
  /// In en, this message translates to:
  /// **'Pincode'**
  String get pinCode;

  /// No description provided for @cityVillageLocation.
  ///
  /// In en, this message translates to:
  /// **'City / Village / Location'**
  String get cityVillageLocation;

  /// No description provided for @taluka.
  ///
  /// In en, this message translates to:
  /// **'Taluka'**
  String get taluka;

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @state.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get state;

  /// No description provided for @locateAddress.
  ///
  /// In en, this message translates to:
  /// **'Locate Address'**
  String get locateAddress;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @currentAddress.
  ///
  /// In en, this message translates to:
  /// **'Current Address'**
  String get currentAddress;

  /// No description provided for @pleaseEnterValidPinCode.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid pin code'**
  String get pleaseEnterValidPinCode;

  /// No description provided for @newAddressAdded.
  ///
  /// In en, this message translates to:
  /// **'New Address Added'**
  String get newAddressAdded;

  /// No description provided for @youHaveUnSavedInfo.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved information. Are you sure you want to go back?'**
  String get youHaveUnSavedInfo;

  /// No description provided for @distance.
  ///
  /// In en, this message translates to:
  /// **'Kms travelled'**
  String get distance;

  /// No description provided for @sso.
  ///
  /// In en, this message translates to:
  /// **'SSO'**
  String get sso;

  /// No description provided for @yms.
  ///
  /// In en, this message translates to:
  /// **'YMS'**
  String get yms;

  /// No description provided for @lowBatteryWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Low battery (<= 20%)!'**
  String get lowBatteryWarningTitle;

  /// No description provided for @lowBatteryWarningSubTitle.
  ///
  /// In en, this message translates to:
  /// **'If the battery charge goes below 10%, application access will be blocked.'**
  String get lowBatteryWarningSubTitle;

  /// No description provided for @lowBatteryDangerTitle.
  ///
  /// In en, this message translates to:
  /// **'Low battery (<=10%)! battery remaining - Access blocked.'**
  String get lowBatteryDangerTitle;

  /// No description provided for @lowBatteryDangerSubTitle.
  ///
  /// In en, this message translates to:
  /// **'Please charge your device to continue using the application.'**
  String get lowBatteryDangerSubTitle;

  /// No description provided for @syncInProcess.
  ///
  /// In en, this message translates to:
  /// **'Syncing in Progress'**
  String get syncInProcess;

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Syncing Failed'**
  String get syncFailed;

  /// No description provided for @syncSuccess.
  ///
  /// In en, this message translates to:
  /// **'Last Synced on'**
  String get syncSuccess;

  /// No description provided for @noDataExists.
  ///
  /// In en, this message translates to:
  /// **'No data exists currently'**
  String get noDataExists;

  /// No description provided for @tabActivityDetails.
  ///
  /// In en, this message translates to:
  /// **'Activity Details'**
  String get tabActivityDetails;

  /// No description provided for @tabCollectionSummary.
  ///
  /// In en, this message translates to:
  /// **'Collection summary'**
  String get tabCollectionSummary;

  /// No description provided for @helpdesk.
  ///
  /// In en, this message translates to:
  /// **'HelpDesk'**
  String get helpdesk;

  /// No description provided for @raiseTicket.
  ///
  /// In en, this message translates to:
  /// **'Raise a ticket'**
  String get raiseTicket;

  /// No description provided for @resolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get resolved;

  /// No description provided for @needHelpWithYourIssue.
  ///
  /// In en, this message translates to:
  /// **'Need a help with your issue?'**
  String get needHelpWithYourIssue;

  /// No description provided for @ticketDetail.
  ///
  /// In en, this message translates to:
  /// **'Ticket Details'**
  String get ticketDetail;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @issueType.
  ///
  /// In en, this message translates to:
  /// **'Issue type'**
  String get issueType;

  /// No description provided for @issueSubType.
  ///
  /// In en, this message translates to:
  /// **'Issue sub-type'**
  String get issueSubType;

  /// No description provided for @initialComments.
  ///
  /// In en, this message translates to:
  /// **'Initial Comments'**
  String get initialComments;

  /// No description provided for @attachments.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get attachments;

  /// No description provided for @addCommentsAndAttachments.
  ///
  /// In en, this message translates to:
  /// **'Add Comments/Attachments'**
  String get addCommentsAndAttachments;

  /// No description provided for @ticketId.
  ///
  /// In en, this message translates to:
  /// **'Ticket ID'**
  String get ticketId;

  /// No description provided for @lastSyncedOn.
  ///
  /// In en, this message translates to:
  /// **'*Last Synced on : '**
  String get lastSyncedOn;

  /// No description provided for @dashboardCollectionSummaryNoData.
  ///
  /// In en, this message translates to:
  /// **'-'**
  String get dashboardCollectionSummaryNoData;

  /// No description provided for @addAttachmentText.
  ///
  /// In en, this message translates to:
  /// **'Add Attachment'**
  String get addAttachmentText;

  /// No description provided for @acceptableTooltipText.
  ///
  /// In en, this message translates to:
  /// **'Acceptable file formats: .pdf, .jpeg, .png. Maximum size per image: 2 MB'**
  String get acceptableTooltipText;

  /// No description provided for @acknowledgmentImageTooltipText.
  ///
  /// In en, this message translates to:
  /// **'Acceptable file formats: .pdf, .jpeg, .png, .tiff. Maximum size per image: 2 MB'**
  String get acknowledgmentImageTooltipText;

  /// No description provided for @okText.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get okText;

  /// No description provided for @technicalError.
  ///
  /// In en, this message translates to:
  /// **'Technical Error'**
  String get technicalError;

  /// No description provided for @ticketHasBeenResolved.
  ///
  /// In en, this message translates to:
  /// **'Your ticket has been resolved'**
  String get ticketHasBeenResolved;

  /// No description provided for @ticketResolvedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This message is to confirm that we have resolved and closed your ticket Number'**
  String get ticketResolvedSubtitle;

  /// No description provided for @nachInActive.
  ///
  /// In en, this message translates to:
  /// **'Register NACH(Inactive)'**
  String get nachInActive;

  /// No description provided for @nachPending.
  ///
  /// In en, this message translates to:
  /// **'Register NACH(Pending)'**
  String get nachPending;

  /// No description provided for @nachDeclined.
  ///
  /// In en, this message translates to:
  /// **'Register NACH(Declined)'**
  String get nachDeclined;

  /// No description provided for @latestComment.
  ///
  /// In en, this message translates to:
  /// **'Latest comment'**
  String get latestComment;

  /// No description provided for @helpdeskNotificationSubtitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Your Ticket number'**
  String get helpdeskNotificationSubtitlePrefix;

  /// No description provided for @helpdeskNotificationSubtitleSuffix.
  ///
  /// In en, this message translates to:
  /// **'has been resolved by the support team. To know more click here'**
  String get helpdeskNotificationSubtitleSuffix;

  /// No description provided for @noValidNumberForAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Customer does not have a registered mobile number for authentication'**
  String get noValidNumberForAuthentication;

  /// No description provided for @mobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobile;

  /// No description provided for @phoneType.
  ///
  /// In en, this message translates to:
  /// **'Phone type'**
  String get phoneType;

  /// No description provided for @numberAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'Number already exists'**
  String get numberAlreadyExists;

  /// No description provided for @mobileContactNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile contact number'**
  String get mobileContactNumber;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @contactAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Contact No. Authentication'**
  String get contactAuthentication;

  /// No description provided for @otpTimeout.
  ///
  /// In en, this message translates to:
  /// **'OTP Timeout'**
  String get otpTimeout;

  /// No description provided for @otpTimeoutMessage.
  ///
  /// In en, this message translates to:
  /// **'You have exhausted all {limit} attempts. Please try again after sometime'**
  String otpTimeoutMessage(Object limit);

  /// No description provided for @otpExpired.
  ///
  /// In en, this message translates to:
  /// **'OTP Expired'**
  String get otpExpired;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please try again'**
  String get tryAgain;

  /// No description provided for @verificationSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Verification successful'**
  String get verificationSuccessful;

  /// No description provided for @otpSent.
  ///
  /// In en, this message translates to:
  /// **'OTP sent on customer’s registered mobile no verified successfully,verify the new number to be added'**
  String get otpSent;

  /// No description provided for @incorrectOTP.
  ///
  /// In en, this message translates to:
  /// **'Incorrect OTP'**
  String get incorrectOTP;

  /// No description provided for @newNumberAdded.
  ///
  /// In en, this message translates to:
  /// **'New number added'**
  String get newNumberAdded;

  /// No description provided for @otpSuccess.
  ///
  /// In en, this message translates to:
  /// **'OTP verification done successfully'**
  String get otpSuccess;

  /// No description provided for @verifyNumber.
  ///
  /// In en, this message translates to:
  /// **'Verify Mobile Number'**
  String get verifyNumber;

  /// No description provided for @passwordNewlyNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter One Time Password sent on customer’s newly added mobile number'**
  String get passwordNewlyNumber;

  /// No description provided for @passwordRegisteredNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter One Time Password sent on customer’s registered mobile number'**
  String get passwordRegisteredNumber;

  /// No description provided for @enterOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP'**
  String get enterOtp;

  /// No description provided for @otpNotReceived.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive OTP?'**
  String get otpNotReceived;

  /// No description provided for @resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOtp;

  /// No description provided for @otpExpire.
  ///
  /// In en, this message translates to:
  /// **'OTP Expires in'**
  String get otpExpire;

  /// No description provided for @invalidNumber.
  ///
  /// In en, this message translates to:
  /// **'Invalid mobile number'**
  String get invalidNumber;

  /// No description provided for @forVerification.
  ///
  /// In en, this message translates to:
  /// **'for verification'**
  String get forVerification;

  /// No description provided for @maskedPlaceHolder.
  ///
  /// In en, this message translates to:
  /// **'XXXXXX'**
  String get maskedPlaceHolder;

  /// No description provided for @showAllContact.
  ///
  /// In en, this message translates to:
  /// **'Showing all contact details'**
  String get showAllContact;

  /// No description provided for @addContact.
  ///
  /// In en, this message translates to:
  /// **'Add Contact Number'**
  String get addContact;

  /// No description provided for @feDetailText.
  ///
  /// In en, this message translates to:
  /// **'FE Detail'**
  String get feDetailText;

  /// No description provided for @errorReceiptNotificationTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Attention needed:'**
  String get errorReceiptNotificationTitlePrefix;

  /// No description provided for @errorReceiptNotificationTitlePrefix1.
  ///
  /// In en, this message translates to:
  /// **'has not resolved error reported on'**
  String get errorReceiptNotificationTitlePrefix1;

  /// No description provided for @errorReceiptNotificationTitleSuffix.
  ///
  /// In en, this message translates to:
  /// **'receipts'**
  String get errorReceiptNotificationTitleSuffix;

  /// No description provided for @rejectedPisNotificationTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'PIS no.'**
  String get rejectedPisNotificationTitlePrefix;

  /// No description provided for @rejectedPisNotificationTitleSuffix.
  ///
  /// In en, this message translates to:
  /// **'has not been actioned.'**
  String get rejectedPisNotificationTitleSuffix;

  /// No description provided for @errorReceiptNotificationContentPrefix.
  ///
  /// In en, this message translates to:
  /// **'has not resolved'**
  String get errorReceiptNotificationContentPrefix;

  /// No description provided for @errorReceiptNotificationContentSuffix.
  ///
  /// In en, this message translates to:
  /// **'receipts post error being reported. Click this notification to call and notify the executive to resolve this issue.'**
  String get errorReceiptNotificationContentSuffix;

  /// No description provided for @rejectedPisNotificationContentPrefix.
  ///
  /// In en, this message translates to:
  /// **'has not been actioned by FE'**
  String get rejectedPisNotificationContentPrefix;

  /// No description provided for @rejectedPisNotificationContentPrefix1.
  ///
  /// In en, this message translates to:
  /// **'since last'**
  String get rejectedPisNotificationContentPrefix1;

  /// No description provided for @rejectedPisNotificationContentSuffix.
  ///
  /// In en, this message translates to:
  /// **'days. Click this notification to call the FE and notify the executive to rectify this PIS.'**
  String get rejectedPisNotificationContentSuffix;

  /// No description provided for @updatedAsOn.
  ///
  /// In en, this message translates to:
  /// **'Updated as on'**
  String get updatedAsOn;

  /// No description provided for @customerJailNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer is in jail for the contract number linked to your contract'**
  String get customerJailNotificationTitle;

  /// No description provided for @customerJailNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Please note that the customer is in jail for the contract which is linked to your contract number'**
  String get customerJailNotificationBody;

  /// No description provided for @vehicleSeizedGovNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle seized by government authority for the contract number linked to your contract'**
  String get vehicleSeizedGovNotificationTitle;

  /// No description provided for @vehicleSeizedGovNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Please note that the vehicle is seized by the government authority for the contract which is linked to your contract number'**
  String get vehicleSeizedGovNotificationBody;

  /// No description provided for @customerSettleNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Settlement request has been received for the contract number linked to your contract'**
  String get customerSettleNotificationTitle;

  /// No description provided for @customerSettleNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Please note that the customer has asked for settlement and customer details are in the disposition, for the contract which is linked to your contract number'**
  String get customerSettleNotificationBody;

  /// No description provided for @customerExpiredNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer has expired for the contract number linked to your contract'**
  String get customerExpiredNotificationTitle;

  /// No description provided for @customerExpiredNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Please note: The customer has died and the details are in the disposition, for the contract which is linked to your contract number'**
  String get customerExpiredNotificationBody;

  /// No description provided for @vehicleStolenNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Theft/Stolen for the contract number linked to your contract'**
  String get vehicleStolenNotificationTitle;

  /// No description provided for @vehicleStolenNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Please note that the details of the Vehicle that has been stolen are described in the disposition for the contract which is linked to your contract number'**
  String get vehicleStolenNotificationBody;

  /// No description provided for @vehicleAccidentNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **' Vehicle met an accident for the contract number linked to your contract'**
  String get vehicleAccidentNotificationTitle;

  /// No description provided for @vehicleAccidentNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Please note: All the details of the vehicle that has met with an accident are in the disposition for the contract which is linked to your contract number'**
  String get vehicleAccidentNotificationBody;

  /// No description provided for @customerNotTraceNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer and Vehicle aren\'t traceable for the contract number linked to your contract'**
  String get customerNotTraceNotificationTitle;

  /// No description provided for @customerNotTraceNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Please note that the Customer and Vehicle are not traceable for the contract which is linked to your contract number'**
  String get customerNotTraceNotificationBody;

  /// No description provided for @vehicleTraceableNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Repossession completed for the contract number linked to your contract'**
  String get vehicleTraceableNotificationTitle;

  /// No description provided for @vehicleTraceableNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Kindly note Repossession has been completed for the contract which is linked to your contract number'**
  String get vehicleTraceableNotificationBody;

  /// No description provided for @probableNPANotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Contract linked to your contract has become probable NPA (>= 60 DPD)'**
  String get probableNPANotificationTitle;

  /// No description provided for @probableNPANotificationBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Contract Linked to your contract number'**
  String get probableNPANotificationBodyPrefix;

  /// No description provided for @probableNPANotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'has become probable NPA.'**
  String get probableNPANotificationBodySuffix;

  /// No description provided for @npaNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Contract linked to your contract has become NPA (>=90 DPD)'**
  String get npaNotificationTitle;

  /// No description provided for @npaNotificationBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Contract Linked to your contract number'**
  String get npaNotificationBodyPrefix;

  /// No description provided for @npaNotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'has become NPA.'**
  String get npaNotificationBodySuffix;

  /// No description provided for @paymentOnNonNPANotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'A Payment has been received in a PD/SBC/HBC contract linked to your contract'**
  String get paymentOnNonNPANotificationTitle;

  /// No description provided for @paymentOnNonNPANotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Payment has been made in a PD/SBC/HBC contract which is linked to your contract number'**
  String get paymentOnNonNPANotificationBody;

  /// No description provided for @paymentOnNPANotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment has been received in a NPA/BD/DL contract linked to your contract'**
  String get paymentOnNPANotificationTitle;

  /// No description provided for @paymentOnNPANotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Payment has been made in a NPA/BD/DL contract which is linked to your contract number'**
  String get paymentOnNPANotificationBody;

  /// No description provided for @legalActionNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Legal action has been initiated for the contract number linked to your contract'**
  String get legalActionNotificationTitle;

  /// No description provided for @legalActionNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'A legal action has been initiated on the contract which is linked to your contract number'**
  String get legalActionNotificationBody;

  /// No description provided for @repossessionNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Repossession completed for the contract number linked to your contract'**
  String get repossessionNotificationTitle;

  /// No description provided for @repossessionNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Kindly note Repossession has been completed for the contract which is linked to your contract number'**
  String get repossessionNotificationBody;

  /// No description provided for @contactAddUpdateNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact number added/updated for the contract number linked to your contract'**
  String get contactAddUpdateNotificationTitle;

  /// No description provided for @newAddressContactNotificationBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'A new'**
  String get newAddressContactNotificationBodyPrefix;

  /// No description provided for @contactAddedNotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'added for the contract which is linked to your contract number'**
  String get contactAddedNotificationBodySuffix;

  /// No description provided for @contactUpdatedNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'updated for the contract which is linked to your contract number'**
  String get contactUpdatedNotificationBody;

  /// No description provided for @addressAddUpdateNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Address added/updated for the contract number linked to your contract'**
  String get addressAddUpdateNotificationTitle;

  /// No description provided for @addressAddedNotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'number added for the contract which is linked to your contract number'**
  String get addressAddedNotificationBodySuffix;

  /// No description provided for @addressUpdatedNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'updated for the contract which is linked to your contract number'**
  String get addressUpdatedNotificationBody;

  /// No description provided for @supervisorVisitNotificationTitle.
  ///
  /// In en, this message translates to:
  /// **'FE has raised the case for your visit'**
  String get supervisorVisitNotificationTitle;

  /// No description provided for @supervisorVisitNotificationBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Contract Number'**
  String get supervisorVisitNotificationBodyPrefix;

  /// No description provided for @supervisorVisitNotificationBodyPrefix1.
  ///
  /// In en, this message translates to:
  /// **'is referred by'**
  String get supervisorVisitNotificationBodyPrefix1;

  /// No description provided for @supervisorVisitNotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'for your visit. Please visit web module to take action.'**
  String get supervisorVisitNotificationBodySuffix;

  /// No description provided for @nachMandateSuccessHeader.
  ///
  /// In en, this message translates to:
  /// **'setup successful for Contract number'**
  String get nachMandateSuccessHeader;

  /// No description provided for @nachMandateSuccessBody.
  ///
  /// In en, this message translates to:
  /// **'The mandate setup is successful for Contract number'**
  String get nachMandateSuccessBody;

  /// No description provided for @nachMandateDeclinedHeader.
  ///
  /// In en, this message translates to:
  /// **'declined for Contract Number'**
  String get nachMandateDeclinedHeader;

  /// No description provided for @nachMandateDeclinedBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'The mandate setup  for Contract number'**
  String get nachMandateDeclinedBodyPrefix;

  /// No description provided for @nachMandateDeclinedBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'for  has been declined. Please contact the customer for the next steps'**
  String get nachMandateDeclinedBodySuffix;

  /// No description provided for @nachMandatePendingHeader.
  ///
  /// In en, this message translates to:
  /// **'is pending'**
  String get nachMandatePendingHeader;

  /// No description provided for @nachMandatePendingBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'The mandate setup is pending for Contract number'**
  String get nachMandatePendingBodyPrefix;

  /// No description provided for @nachMandatePendingBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'please follow up with the customer for closure'**
  String get nachMandatePendingBodySuffix;

  /// No description provided for @fEJointNotificationHeader.
  ///
  /// In en, this message translates to:
  /// **'Supervisor joint visit due tomorrow.'**
  String get fEJointNotificationHeader;

  /// No description provided for @fESelfNotificationHeader.
  ///
  /// In en, this message translates to:
  /// **'Customer revisit due tomorrow.'**
  String get fESelfNotificationHeader;

  /// No description provided for @abmAcmJointNotificationHeader.
  ///
  /// In en, this message translates to:
  /// **'Joint visit with FE is due tomorrow.'**
  String get abmAcmJointNotificationHeader;

  /// No description provided for @abmAcmSelfNotificationHeader.
  ///
  /// In en, this message translates to:
  /// **'Customer self visit due tomorrow.'**
  String get abmAcmSelfNotificationHeader;

  /// No description provided for @fEJointNotificationBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Your joint visit with supervisor on'**
  String get fEJointNotificationBodyPrefix;

  /// No description provided for @fEJointNotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'contracts is due tomorrow. Please plan accordingly.'**
  String get fEJointNotificationBodySuffix;

  /// No description provided for @fESelfNotificationBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Your visit on'**
  String get fESelfNotificationBodyPrefix;

  /// No description provided for @fESelfNotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'contracts as per supervisor response is due tomorrow. Please plan accordingly.'**
  String get fESelfNotificationBodySuffix;

  /// No description provided for @abmAcmJointNotificationBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Your joint visit with FE'**
  String get abmAcmJointNotificationBodyPrefix;

  /// No description provided for @abmAcmJointNotificationBodyMiddle.
  ///
  /// In en, this message translates to:
  /// **'on'**
  String get abmAcmJointNotificationBodyMiddle;

  /// No description provided for @abmAcmJointNotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'contracts is due tomorrow. Please plan accordingly.'**
  String get abmAcmJointNotificationBodySuffix;

  /// No description provided for @abmAcmSelfNotificationBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Your self visit on'**
  String get abmAcmSelfNotificationBodyPrefix;

  /// No description provided for @abmAcmSelfNotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'contracts based on your executive\'s request is due tomorrow. Please plan accordingly.'**
  String get abmAcmSelfNotificationBodySuffix;

  /// No description provided for @addressWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'This address was not found'**
  String get addressWasNotFound;

  /// No description provided for @rejectedPisNotificationHeaderPrefix.
  ///
  /// In en, this message translates to:
  /// **'PIS no.'**
  String get rejectedPisNotificationHeaderPrefix;

  /// No description provided for @rejectedPisNotificationHeaderSuffix.
  ///
  /// In en, this message translates to:
  /// **'has been rejected.'**
  String get rejectedPisNotificationHeaderSuffix;

  /// No description provided for @rejectedPisNotificationBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'PIS no.'**
  String get rejectedPisNotificationBodyPrefix;

  /// No description provided for @rejectedPisNotificationBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'has been rejected by cashier. Please rectify and submit again.'**
  String get rejectedPisNotificationBodySuffix;

  /// No description provided for @superVisorJointVisitHeader.
  ///
  /// In en, this message translates to:
  /// **'Contract flagged for supervisor joint visit.'**
  String get superVisorJointVisitHeader;

  /// No description provided for @superVisorFESelfHeader.
  ///
  /// In en, this message translates to:
  /// **'Contract flagged for revisit.'**
  String get superVisorFESelfHeader;

  /// No description provided for @superVisorSelfVisitHeader.
  ///
  /// In en, this message translates to:
  /// **'Contract flagged for supervisor self visit.'**
  String get superVisorSelfVisitHeader;

  /// No description provided for @autoClosedReceivedPaymentHeader.
  ///
  /// In en, this message translates to:
  /// **'Contract auto completed for supervisor visit request'**
  String get autoClosedReceivedPaymentHeader;

  /// No description provided for @supervisorReviewCompletedHeader.
  ///
  /// In en, this message translates to:
  /// **'Supervisor review completed'**
  String get supervisorReviewCompletedHeader;

  /// No description provided for @superVisorJointVisitDateBody.
  ///
  /// In en, this message translates to:
  /// **'have been flagged for supervisor joint visit, scheduled for'**
  String get superVisorJointVisitDateBody;

  /// No description provided for @superVisorJointVisitBody.
  ///
  /// In en, this message translates to:
  /// **'have been flagged for supervisor joint visit. Please contact supervisor and schedule a follow up based on his/her availability.'**
  String get superVisorJointVisitBody;

  /// No description provided for @superVisorFESelfDateBody.
  ///
  /// In en, this message translates to:
  /// **'have been flagged for revisit, scheduled for'**
  String get superVisorFESelfDateBody;

  /// No description provided for @superVisorFESelfBody.
  ///
  /// In en, this message translates to:
  /// **'have been flagged for revisit. Please discuss with customer and schedule a follow up based on customer\'s availability.'**
  String get superVisorFESelfBody;

  /// No description provided for @superVisorSelfVisitDateBody.
  ///
  /// In en, this message translates to:
  /// **'have been flagged for supervisor self visit, scheduled for'**
  String get superVisorSelfVisitDateBody;

  /// No description provided for @superVisorSelfVisitBody.
  ///
  /// In en, this message translates to:
  /// **'have been flagged for supervisor self visit. Please contact supervisor and schedule a follow up based on his/her planned visit.'**
  String get superVisorSelfVisitBody;

  /// No description provided for @autoClosedReceivedPaymentBody.
  ///
  /// In en, this message translates to:
  /// **'have been auto completed for supervisor visit request as payment received.'**
  String get autoClosedReceivedPaymentBody;

  /// No description provided for @supervisorReviewCompletedBodyPrefix.
  ///
  /// In en, this message translates to:
  /// **'Supervisor review completed for'**
  String get supervisorReviewCompletedBodyPrefix;

  /// No description provided for @supervisorReviewCompletedBodySuffix.
  ///
  /// In en, this message translates to:
  /// **'. Please review the disposition posted by Supervisor.'**
  String get supervisorReviewCompletedBodySuffix;

  /// No description provided for @timeoutErrorSRP.
  ///
  /// In en, this message translates to:
  /// **'SRP generation in progress. Please try after sometime. In case issue persists, please contact helpdesk.'**
  String get timeoutErrorSRP;

  /// No description provided for @deamonAppErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Access Denied'**
  String get deamonAppErrorTitle;

  /// No description provided for @deamonAppErrorDescription.
  ///
  /// In en, this message translates to:
  /// **'Please contact helpdesk for resolution.'**
  String get deamonAppErrorDescription;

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

  /// No description provided for @proceed.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get proceed;

  /// No description provided for @saveWithoutOTPVerification.
  ///
  /// In en, this message translates to:
  /// **'Save without OTP verification'**
  String get saveWithoutOTPVerification;

  /// No description provided for @noCommunication.
  ///
  /// In en, this message translates to:
  /// **'No communications will be triggered without verification'**
  String get noCommunication;

  /// No description provided for @visitToBase.
  ///
  /// In en, this message translates to:
  /// **'Visit to base'**
  String get visitToBase;

  /// No description provided for @visitToBaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Additional information required'**
  String get visitToBaseTitle;

  /// No description provided for @visitToBaseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your location will be captured for conveyance purpose, Are you sure?'**
  String get visitToBaseSubtitle;

  /// No description provided for @visitToBaseSuccess.
  ///
  /// In en, this message translates to:
  /// **'Geo-coordinates captured successfully!'**
  String get visitToBaseSuccess;

  /// No description provided for @visitToBaseFailure.
  ///
  /// In en, this message translates to:
  /// **'Geo-coordinated capture failed'**
  String get visitToBaseFailure;

  /// No description provided for @hpaNumber.
  ///
  /// In en, this message translates to:
  /// **'HPA Number'**
  String get hpaNumber;

  /// No description provided for @policeStationName.
  ///
  /// In en, this message translates to:
  /// **'Police Station Name'**
  String get policeStationName;

  /// No description provided for @courtName.
  ///
  /// In en, this message translates to:
  /// **'Court Name'**
  String get courtName;

  /// No description provided for @yardName.
  ///
  /// In en, this message translates to:
  /// **'Yard Name'**
  String get yardName;

  /// No description provided for @branchName.
  ///
  /// In en, this message translates to:
  /// **'Branch Name'**
  String get branchName;

  /// No description provided for @visitTo.
  ///
  /// In en, this message translates to:
  /// **'Visit to'**
  String get visitTo;

  /// No description provided for @nonCustomerVisit.
  ///
  /// In en, this message translates to:
  /// **'Non Customer Visit'**
  String get nonCustomerVisit;

  /// No description provided for @nonCustomerVisitSuccess.
  ///
  /// In en, this message translates to:
  /// **'Non Customer Visit Recorded Successfully'**
  String get nonCustomerVisitSuccess;

  /// No description provided for @nonCustomerVisitFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to record Non Customer Visit'**
  String get nonCustomerVisitFailed;
}

class _CollectionCommonLocalizationsDelegate
    extends LocalizationsDelegate<CollectionCommonLocalizations> {
  const _CollectionCommonLocalizationsDelegate();

  @override
  Future<CollectionCommonLocalizations> load(Locale locale) {
    return SynchronousFuture<CollectionCommonLocalizations>(
        lookupCollectionCommonLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CollectionCommonLocalizationsDelegate old) => false;
}

CollectionCommonLocalizations lookupCollectionCommonLocalizations(
    Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return CollectionCommonLocalizationsEn();
  }

  throw FlutterError(
      'CollectionCommonLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
