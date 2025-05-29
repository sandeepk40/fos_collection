import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'allocated_accounts_localizations_en.dart';

/// Callers can lookup localized strings with an instance of AllocatedAccountLocalizations
/// returned by `AllocatedAccountLocalizations.of(context)`.
///
/// Applications need to include `AllocatedAccountLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/allocated_accounts_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AllocatedAccountLocalizations.localizationsDelegates,
///   supportedLocales: AllocatedAccountLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AllocatedAccountLocalizations.supportedLocales
/// property.
abstract class AllocatedAccountLocalizations {
  AllocatedAccountLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AllocatedAccountLocalizations of(BuildContext context) {
    return Localizations.of<AllocatedAccountLocalizations>(
        context, AllocatedAccountLocalizations)!;
  }

  static const LocalizationsDelegate<AllocatedAccountLocalizations> delegate =
      _AllocatedAccountLocalizationsDelegate();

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

  /// No description provided for @accountDetailsText.
  ///
  /// In en, this message translates to:
  /// **'Account Details'**
  String get accountDetailsText;

  /// No description provided for @callText.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get callText;

  /// No description provided for @whatsAppText.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsAppText;

  /// No description provided for @smsText.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get smsText;

  /// No description provided for @locationText.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationText;

  /// No description provided for @viewStatCardText.
  ///
  /// In en, this message translates to:
  /// **'View Stat\nCard'**
  String get viewStatCardText;

  /// No description provided for @recordPtpText.
  ///
  /// In en, this message translates to:
  /// **'Record\nPTP/MOM'**
  String get recordPtpText;

  /// No description provided for @collectPaymentText.
  ///
  /// In en, this message translates to:
  /// **'Collect payment'**
  String get collectPaymentText;

  /// No description provided for @paymentLinkText.
  ///
  /// In en, this message translates to:
  /// **'Payment\nlink'**
  String get paymentLinkText;

  /// No description provided for @borrowerTitleText.
  ///
  /// In en, this message translates to:
  /// **'Basic Profile'**
  String get borrowerTitleText;

  /// No description provided for @coBorrowerTitleText.
  ///
  /// In en, this message translates to:
  /// **'Co-Borrower'**
  String get coBorrowerTitleText;

  /// No description provided for @guarantorTitleText.
  ///
  /// In en, this message translates to:
  /// **'Guarantor'**
  String get guarantorTitleText;

  /// No description provided for @borrowerLabelText.
  ///
  /// In en, this message translates to:
  /// **'Borrower/Co-Borrower/Guarantor'**
  String get borrowerLabelText;

  /// No description provided for @paymentDetailsLabelText.
  ///
  /// In en, this message translates to:
  /// **'Loan Details'**
  String get paymentDetailsLabelText;

  /// No description provided for @vehicleDetailsLabelText.
  ///
  /// In en, this message translates to:
  /// **'Vehicle/Collateral Details'**
  String get vehicleDetailsLabelText;

  /// No description provided for @linkedLoanDetailsLabelText.
  ///
  /// In en, this message translates to:
  /// **'Linked Loan Details'**
  String get linkedLoanDetailsLabelText;

  /// No description provided for @legalHistoryLabelText.
  ///
  /// In en, this message translates to:
  /// **'Legal History'**
  String get legalHistoryLabelText;

  /// No description provided for @paymentHistoryLabelText.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get paymentHistoryLabelText;

  /// No description provided for @locationHistoryLabelText.
  ///
  /// In en, this message translates to:
  /// **'Location History'**
  String get locationHistoryLabelText;

  /// No description provided for @bureauHistoryLabelText.
  ///
  /// In en, this message translates to:
  /// **'Bureau History'**
  String get bureauHistoryLabelText;

  /// No description provided for @lineOfBusinessText.
  ///
  /// In en, this message translates to:
  /// **'Line of business'**
  String get lineOfBusinessText;

  /// No description provided for @contractTypeText.
  ///
  /// In en, this message translates to:
  /// **'Contract type'**
  String get contractTypeText;

  /// No description provided for @loanDateText.
  ///
  /// In en, this message translates to:
  /// **'Loan date'**
  String get loanDateText;

  /// No description provided for @loanAmountText.
  ///
  /// In en, this message translates to:
  /// **'Loan amount'**
  String get loanAmountText;

  /// No description provided for @noOfInstallmentsText.
  ///
  /// In en, this message translates to:
  /// **'No of installments'**
  String get noOfInstallmentsText;

  /// No description provided for @frequencyText.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequencyText;

  /// No description provided for @nextInstallmentAmountText.
  ///
  /// In en, this message translates to:
  /// **'Next installment amount'**
  String get nextInstallmentAmountText;

  /// No description provided for @nextInstallmentDateText.
  ///
  /// In en, this message translates to:
  /// **'Next installment date'**
  String get nextInstallmentDateText;

  /// No description provided for @futureSOHText.
  ///
  /// In en, this message translates to:
  /// **'Future SOH'**
  String get futureSOHText;

  /// No description provided for @contractStatusText.
  ///
  /// In en, this message translates to:
  /// **'Contract status'**
  String get contractStatusText;

  /// No description provided for @openingDPDAgeingText.
  ///
  /// In en, this message translates to:
  /// **'Opening DPD (Ageing)'**
  String get openingDPDAgeingText;

  /// No description provided for @currentDPDAgeingText.
  ///
  /// In en, this message translates to:
  /// **'Current DPD (Ageing)'**
  String get currentDPDAgeingText;

  /// No description provided for @peakAgeingText.
  ///
  /// In en, this message translates to:
  /// **'Peak ageing'**
  String get peakAgeingText;

  /// No description provided for @amountCollectedTillDateText.
  ///
  /// In en, this message translates to:
  /// **'Amount collected till date'**
  String get amountCollectedTillDateText;

  /// No description provided for @noOfInstallmentsPaidText.
  ///
  /// In en, this message translates to:
  /// **'No of installments paid'**
  String get noOfInstallmentsPaidText;

  /// No description provided for @totalOverdueText.
  ///
  /// In en, this message translates to:
  /// **'Total overdue'**
  String get totalOverdueText;

  /// No description provided for @chequeReturnChargesText.
  ///
  /// In en, this message translates to:
  /// **'Cheque return charges'**
  String get chequeReturnChargesText;

  /// No description provided for @aicText.
  ///
  /// In en, this message translates to:
  /// **'AIC'**
  String get aicText;

  /// No description provided for @legalChargesText.
  ///
  /// In en, this message translates to:
  /// **'Legal charges'**
  String get legalChargesText;

  /// No description provided for @vehicleReleaseChargesText.
  ///
  /// In en, this message translates to:
  /// **'Vehicle release charges'**
  String get vehicleReleaseChargesText;

  /// No description provided for @cashHandlingChargesText.
  ///
  /// In en, this message translates to:
  /// **'Cash handling charges'**
  String get cashHandlingChargesText;

  /// No description provided for @npaCategoryText.
  ///
  /// In en, this message translates to:
  /// **'NPA category'**
  String get npaCategoryText;

  /// No description provided for @disposalLossDateText.
  ///
  /// In en, this message translates to:
  /// **'Disposal loss date'**
  String get disposalLossDateText;

  /// No description provided for @deliquencyStringText.
  ///
  /// In en, this message translates to:
  /// **'Deliquency string\n(last 6 months)'**
  String get deliquencyStringText;

  /// No description provided for @collectionPropensityText.
  ///
  /// In en, this message translates to:
  /// **'Collection propensity'**
  String get collectionPropensityText;

  /// No description provided for @repaymentScheduleViewText.
  ///
  /// In en, this message translates to:
  /// **'Repayment schedule'**
  String get repaymentScheduleViewText;

  /// No description provided for @viewText.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get viewText;

  /// No description provided for @repaymentScheduleTitleText.
  ///
  /// In en, this message translates to:
  /// **'Repayment Schedule'**
  String get repaymentScheduleTitleText;

  /// No description provided for @offUsLastPaymentDateText.
  ///
  /// In en, this message translates to:
  /// **'Off-us last payment date'**
  String get offUsLastPaymentDateText;

  /// No description provided for @offUsPaymentAmountText.
  ///
  /// In en, this message translates to:
  /// **'Off-us payment amount'**
  String get offUsPaymentAmountText;

  /// No description provided for @offUsDefaultDateText.
  ///
  /// In en, this message translates to:
  /// **'Off-us default date'**
  String get offUsDefaultDateText;

  /// No description provided for @offUsDefaultDPDText.
  ///
  /// In en, this message translates to:
  /// **'Off-us default DPD'**
  String get offUsDefaultDPDText;

  /// No description provided for @productTypeText.
  ///
  /// In en, this message translates to:
  /// **'Product type'**
  String get productTypeText;

  /// No description provided for @writtenOffText.
  ///
  /// In en, this message translates to:
  /// **'Written off'**
  String get writtenOffText;

  /// No description provided for @suitFiledAndWilfulDefaulterText.
  ///
  /// In en, this message translates to:
  /// **'Suit field & wilful defaulter'**
  String get suitFiledAndWilfulDefaulterText;

  /// No description provided for @bureauAddressText.
  ///
  /// In en, this message translates to:
  /// **'Bureau address'**
  String get bureauAddressText;

  /// No description provided for @viewAllText.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAllText;

  /// No description provided for @bureauContactDetailsText.
  ///
  /// In en, this message translates to:
  /// **'Bureau contact details'**
  String get bureauContactDetailsText;

  /// No description provided for @businessLineText.
  ///
  /// In en, this message translates to:
  /// **'Business\nline'**
  String get businessLineText;

  /// No description provided for @noOfAccountsText.
  ///
  /// In en, this message translates to:
  /// **'No. of\naccounts'**
  String get noOfAccountsText;

  /// No description provided for @npcBdDlCaseCountText.
  ///
  /// In en, this message translates to:
  /// **'NPC/BD/DL case count'**
  String get npcBdDlCaseCountText;

  /// No description provided for @amountOverdueText.
  ///
  /// In en, this message translates to:
  /// **'Amount overdue'**
  String get amountOverdueText;

  /// No description provided for @bureauContactTitleText.
  ///
  /// In en, this message translates to:
  /// **'Bureau Contact'**
  String get bureauContactTitleText;

  /// No description provided for @dueDateText.
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get dueDateText;

  /// No description provided for @dueDayText.
  ///
  /// In en, this message translates to:
  /// **'Due day'**
  String get dueDayText;

  /// No description provided for @installmentAmountText.
  ///
  /// In en, this message translates to:
  /// **'Installment amount'**
  String get installmentAmountText;

  /// No description provided for @installmentNoText.
  ///
  /// In en, this message translates to:
  /// **'Installment No'**
  String get installmentNoText;

  /// No description provided for @installmentDateText.
  ///
  /// In en, this message translates to:
  /// **'Installment Date'**
  String get installmentDateText;

  /// No description provided for @installmentTypeText.
  ///
  /// In en, this message translates to:
  /// **'Instalment Type'**
  String get installmentTypeText;

  /// No description provided for @amountFinancedText.
  ///
  /// In en, this message translates to:
  /// **'Amount Financed'**
  String get amountFinancedText;

  /// No description provided for @tenureText.
  ///
  /// In en, this message translates to:
  /// **'Tenure (months)'**
  String get tenureText;

  /// No description provided for @rateText.
  ///
  /// In en, this message translates to:
  /// **'Rate (%)'**
  String get rateText;

  /// No description provided for @totalText.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get totalText;

  /// No description provided for @rcNoSerialNoText.
  ///
  /// In en, this message translates to:
  /// **'RC no./Serial no.'**
  String get rcNoSerialNoText;

  /// No description provided for @rcUpdatedText.
  ///
  /// In en, this message translates to:
  /// **'RC updated'**
  String get rcUpdatedText;

  /// No description provided for @colorOfVehicleText.
  ///
  /// In en, this message translates to:
  /// **'Color of vehicle'**
  String get colorOfVehicleText;

  /// No description provided for @manufacturingYearText.
  ///
  /// In en, this message translates to:
  /// **'Manufacturing year'**
  String get manufacturingYearText;

  /// No description provided for @yesText.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesText;

  /// No description provided for @noText.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noText;

  /// No description provided for @clusterIdText.
  ///
  /// In en, this message translates to:
  /// **'Cluster ID (Total # of accounts)'**
  String get clusterIdText;

  /// No description provided for @nameText.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameText;

  /// No description provided for @fatherNameText.
  ///
  /// In en, this message translates to:
  /// **'Father\'s name'**
  String get fatherNameText;

  /// No description provided for @permanentAddressText.
  ///
  /// In en, this message translates to:
  /// **'Permanent address'**
  String get permanentAddressText;

  /// No description provided for @currentAddressText.
  ///
  /// In en, this message translates to:
  /// **'Current address'**
  String get currentAddressText;

  /// No description provided for @officeAddressText.
  ///
  /// In en, this message translates to:
  /// **'Office address'**
  String get officeAddressText;

  /// No description provided for @mobileNumberText.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumberText;

  /// No description provided for @altMobileNumberText.
  ///
  /// In en, this message translates to:
  /// **'Alternate mobile number'**
  String get altMobileNumberText;

  /// No description provided for @customerSegmentationText.
  ///
  /// In en, this message translates to:
  /// **'Customer segmentation'**
  String get customerSegmentationText;

  /// No description provided for @customerSegmentationSubtypeText.
  ///
  /// In en, this message translates to:
  /// **'Customer segmentation sub-type'**
  String get customerSegmentationSubtypeText;

  /// No description provided for @entityNameText.
  ///
  /// In en, this message translates to:
  /// **'Entity Name'**
  String get entityNameText;

  /// No description provided for @constitutionText.
  ///
  /// In en, this message translates to:
  /// **'Constitution'**
  String get constitutionText;

  /// No description provided for @registeredAddressText.
  ///
  /// In en, this message translates to:
  /// **'Registered address'**
  String get registeredAddressText;

  /// No description provided for @placeOfBusinessAddressText.
  ///
  /// In en, this message translates to:
  /// **'Place of business address'**
  String get placeOfBusinessAddressText;

  /// No description provided for @officePhoneNumberText.
  ///
  /// In en, this message translates to:
  /// **'Office phone number'**
  String get officePhoneNumberText;

  /// No description provided for @representativeNameText.
  ///
  /// In en, this message translates to:
  /// **'Representative Name'**
  String get representativeNameText;

  /// No description provided for @representativeDesignationText.
  ///
  /// In en, this message translates to:
  /// **'Representative designation'**
  String get representativeDesignationText;

  /// No description provided for @representativeMobileNoText.
  ///
  /// In en, this message translates to:
  /// **'Representative mobile no.'**
  String get representativeMobileNoText;

  /// No description provided for @representativeEmailIdText.
  ///
  /// In en, this message translates to:
  /// **'Representative email-ID'**
  String get representativeEmailIdText;

  /// No description provided for @primaryContactText.
  ///
  /// In en, this message translates to:
  /// **'Primary contact no.'**
  String get primaryContactText;

  /// No description provided for @alternateContactText.
  ///
  /// In en, this message translates to:
  /// **'Alternate contact no.'**
  String get alternateContactText;

  /// No description provided for @callNowText.
  ///
  /// In en, this message translates to:
  /// **'Call Now'**
  String get callNowText;

  /// No description provided for @smsNowText.
  ///
  /// In en, this message translates to:
  /// **'SMS Now'**
  String get smsNowText;

  /// No description provided for @whatsappNowText.
  ///
  /// In en, this message translates to:
  /// **'Whatsapp Now'**
  String get whatsappNowText;

  /// No description provided for @phoneCallActionText.
  ///
  /// In en, this message translates to:
  /// **'tel://'**
  String get phoneCallActionText;

  /// No description provided for @officeAddressTypeText.
  ///
  /// In en, this message translates to:
  /// **'OFFICE'**
  String get officeAddressTypeText;

  /// No description provided for @permanentAddressTypeText.
  ///
  /// In en, this message translates to:
  /// **'PERMANENT'**
  String get permanentAddressTypeText;

  /// No description provided for @currentAddressTypeText.
  ///
  /// In en, this message translates to:
  /// **'CURRENT'**
  String get currentAddressTypeText;

  /// No description provided for @filterAndSortText.
  ///
  /// In en, this message translates to:
  /// **'Filter & Sort'**
  String get filterAndSortText;

  /// No description provided for @applyText.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyText;

  /// No description provided for @rollbackText.
  ///
  /// In en, this message translates to:
  /// **'Rollback'**
  String get rollbackText;

  /// No description provided for @openPTPText.
  ///
  /// In en, this message translates to:
  /// **'Open PTP'**
  String get openPTPText;

  /// No description provided for @brokenPTPText.
  ///
  /// In en, this message translates to:
  /// **'Broken PTP'**
  String get brokenPTPText;

  /// No description provided for @newAllocationsText.
  ///
  /// In en, this message translates to:
  /// **'New Allocations'**
  String get newAllocationsText;

  /// No description provided for @followUpText.
  ///
  /// In en, this message translates to:
  /// **'Follow Up'**
  String get followUpText;

  /// No description provided for @nbdText.
  ///
  /// In en, this message translates to:
  /// **'NPA by Definition (NBD)'**
  String get nbdText;

  /// No description provided for @fullyPaidText.
  ///
  /// In en, this message translates to:
  /// **'Fully Paid'**
  String get fullyPaidText;

  /// No description provided for @forwardFlowText.
  ///
  /// In en, this message translates to:
  /// **'Forward flow'**
  String get forwardFlowText;

  /// No description provided for @unpaidThisMonthText.
  ///
  /// In en, this message translates to:
  /// **'Unpaid for this month'**
  String get unpaidThisMonthText;

  /// No description provided for @normalisedText.
  ///
  /// In en, this message translates to:
  /// **'Normal flow'**
  String get normalisedText;

  /// No description provided for @supervisorVisitNeededText.
  ///
  /// In en, this message translates to:
  /// **'Supervisor Visit Needed'**
  String get supervisorVisitNeededText;

  /// No description provided for @preApprovedSettlementOfferText.
  ///
  /// In en, this message translates to:
  /// **'Pre-Approved settlement offer'**
  String get preApprovedSettlementOfferText;

  /// No description provided for @settlementApprovedText.
  ///
  /// In en, this message translates to:
  /// **'Settlement approved'**
  String get settlementApprovedText;

  /// No description provided for @legalInitiatedText.
  ///
  /// In en, this message translates to:
  /// **'Legal initiated'**
  String get legalInitiatedText;

  /// No description provided for @nachActiveText.
  ///
  /// In en, this message translates to:
  /// **'NACH Active'**
  String get nachActiveText;

  /// No description provided for @nonStarterText.
  ///
  /// In en, this message translates to:
  /// **'Non Starter'**
  String get nonStarterText;

  /// No description provided for @monthOnBook36Text.
  ///
  /// In en, this message translates to:
  /// **'30+6 Month on Book'**
  String get monthOnBook36Text;

  /// No description provided for @stabilizedText.
  ///
  /// In en, this message translates to:
  /// **'Stabilized'**
  String get stabilizedText;

  /// No description provided for @partiallyPaidText.
  ///
  /// In en, this message translates to:
  /// **'Partially Paid'**
  String get partiallyPaidText;

  /// No description provided for @last2MonthsNoMovementText.
  ///
  /// In en, this message translates to:
  /// **'Last 2 months no movement'**
  String get last2MonthsNoMovementText;

  /// No description provided for @frequencyOfPaymentsText.
  ///
  /// In en, this message translates to:
  /// **'Frequency of payments'**
  String get frequencyOfPaymentsText;

  /// No description provided for @last3MonthsNoMovementText.
  ///
  /// In en, this message translates to:
  /// **'Last 3 months no movement'**
  String get last3MonthsNoMovementText;

  /// No description provided for @ccReferredText.
  ///
  /// In en, this message translates to:
  /// **'CC Referred'**
  String get ccReferredText;

  /// No description provided for @monthlyText.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthlyText;

  /// No description provided for @quarterlyText.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get quarterlyText;

  /// No description provided for @halfYearlyText.
  ///
  /// In en, this message translates to:
  /// **'Half-yearly'**
  String get halfYearlyText;

  /// No description provided for @dueDateAscendingText.
  ///
  /// In en, this message translates to:
  /// **'Due date (Ascending)'**
  String get dueDateAscendingText;

  /// No description provided for @dueDayAscendingText.
  ///
  /// In en, this message translates to:
  /// **'Due day (Ascending)'**
  String get dueDayAscendingText;

  /// No description provided for @ageingHighToLowText.
  ///
  /// In en, this message translates to:
  /// **'Ageing (High to low)'**
  String get ageingHighToLowText;

  /// No description provided for @totalOverdueAmountHighToLowText.
  ///
  /// In en, this message translates to:
  /// **'Total Overdue Amount (High to low)'**
  String get totalOverdueAmountHighToLowText;

  /// No description provided for @rollBackTextText.
  ///
  /// In en, this message translates to:
  /// **'Rollback'**
  String get rollBackTextText;

  /// No description provided for @openPTPTextText.
  ///
  /// In en, this message translates to:
  /// **'Open PTP'**
  String get openPTPTextText;

  /// No description provided for @brokenPTPTextText.
  ///
  /// In en, this message translates to:
  /// **'Broken PTP'**
  String get brokenPTPTextText;

  /// No description provided for @newAllocationTextText.
  ///
  /// In en, this message translates to:
  /// **'New Allocations'**
  String get newAllocationTextText;

  /// No description provided for @followUpTextText.
  ///
  /// In en, this message translates to:
  /// **'Follow Up'**
  String get followUpTextText;

  /// No description provided for @nbdTextText.
  ///
  /// In en, this message translates to:
  /// **'NPA by Definition (NBD)'**
  String get nbdTextText;

  /// No description provided for @fullyPaidTextText.
  ///
  /// In en, this message translates to:
  /// **'Fully Paid'**
  String get fullyPaidTextText;

  /// No description provided for @forwardFlowTextText.
  ///
  /// In en, this message translates to:
  /// **'Forward flow'**
  String get forwardFlowTextText;

  /// No description provided for @unpaidThisMonthTextText.
  ///
  /// In en, this message translates to:
  /// **'Unpaid for this month'**
  String get unpaidThisMonthTextText;

  /// No description provided for @normalisedTextText.
  ///
  /// In en, this message translates to:
  /// **'Normal flow'**
  String get normalisedTextText;

  /// No description provided for @supervisorVisitNeededTextText.
  ///
  /// In en, this message translates to:
  /// **'Supervisor Visit Needed'**
  String get supervisorVisitNeededTextText;

  /// No description provided for @preApprovedSettlementOfferTextText.
  ///
  /// In en, this message translates to:
  /// **'Pre-Approved settlement offer'**
  String get preApprovedSettlementOfferTextText;

  /// No description provided for @approvedSettlementTextText.
  ///
  /// In en, this message translates to:
  /// **'Settlement approved'**
  String get approvedSettlementTextText;

  /// No description provided for @legalInitiatedTextText.
  ///
  /// In en, this message translates to:
  /// **'Legal initiated'**
  String get legalInitiatedTextText;

  /// No description provided for @nachActiveTextText.
  ///
  /// In en, this message translates to:
  /// **'NACH Active'**
  String get nachActiveTextText;

  /// No description provided for @nonStarterTextText.
  ///
  /// In en, this message translates to:
  /// **'Non Starter'**
  String get nonStarterTextText;

  /// No description provided for @monthOnBook36TextText.
  ///
  /// In en, this message translates to:
  /// **'30+6 Month on Book'**
  String get monthOnBook36TextText;

  /// No description provided for @stabilisedTextText.
  ///
  /// In en, this message translates to:
  /// **'Stabilized'**
  String get stabilisedTextText;

  /// No description provided for @partiallyPaidTextText.
  ///
  /// In en, this message translates to:
  /// **'Partially Paid'**
  String get partiallyPaidTextText;

  /// No description provided for @lastTwoMonthNoMovementTextText.
  ///
  /// In en, this message translates to:
  /// **'Last 2 months no movement'**
  String get lastTwoMonthNoMovementTextText;

  /// No description provided for @riskRatingVeryHighText.
  ///
  /// In en, this message translates to:
  /// **'Very High Risk'**
  String get riskRatingVeryHighText;

  /// No description provided for @riskRatingHighText.
  ///
  /// In en, this message translates to:
  /// **'High Risk'**
  String get riskRatingHighText;

  /// No description provided for @riskRatingMediumText.
  ///
  /// In en, this message translates to:
  /// **'Medium Risk'**
  String get riskRatingMediumText;

  /// No description provided for @riskRatingVeryLowText.
  ///
  /// In en, this message translates to:
  /// **'Very Low Risk'**
  String get riskRatingVeryLowText;

  /// No description provided for @riskRatingLowText.
  ///
  /// In en, this message translates to:
  /// **'Low Risk'**
  String get riskRatingLowText;

  /// No description provided for @allocatedAccountsText.
  ///
  /// In en, this message translates to:
  /// **'Allocated Accounts'**
  String get allocatedAccountsText;

  /// No description provided for @disposalLossAmountText.
  ///
  /// In en, this message translates to:
  /// **'DL Amount:'**
  String get disposalLossAmountText;

  /// No description provided for @overdueDemandText.
  ///
  /// In en, this message translates to:
  /// **'Overdue Demand:'**
  String get overdueDemandText;

  /// No description provided for @currentDemandText.
  ///
  /// In en, this message translates to:
  /// **'Current Demand:'**
  String get currentDemandText;

  /// No description provided for @openingDPDText.
  ///
  /// In en, this message translates to:
  /// **'Opening DPD'**
  String get openingDPDText;

  /// No description provided for @currentDPDText.
  ///
  /// In en, this message translates to:
  /// **'Current DPD'**
  String get currentDPDText;

  /// No description provided for @badDebtDateText.
  ///
  /// In en, this message translates to:
  /// **'Bad Debt Date'**
  String get badDebtDateText;

  /// No description provided for @dlDateText.
  ///
  /// In en, this message translates to:
  /// **'DL Date'**
  String get dlDateText;

  /// No description provided for @lastEmiDateText.
  ///
  /// In en, this message translates to:
  /// **'Last EMI Date'**
  String get lastEmiDateText;

  /// No description provided for @casesText.
  ///
  /// In en, this message translates to:
  /// **'Cases'**
  String get casesText;

  /// No description provided for @sortByText.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortByText;

  /// No description provided for @filterText.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filterText;

  /// No description provided for @veryLowRiskText.
  ///
  /// In en, this message translates to:
  /// **'very low'**
  String get veryLowRiskText;

  /// No description provided for @lowRiskText.
  ///
  /// In en, this message translates to:
  /// **'low'**
  String get lowRiskText;

  /// No description provided for @mediumRiskText.
  ///
  /// In en, this message translates to:
  /// **'medium'**
  String get mediumRiskText;

  /// No description provided for @highRiskText.
  ///
  /// In en, this message translates to:
  /// **'high'**
  String get highRiskText;

  /// No description provided for @veryHighRiskText.
  ///
  /// In en, this message translates to:
  /// **'very high'**
  String get veryHighRiskText;

  /// No description provided for @noDataFoundText.
  ///
  /// In en, this message translates to:
  /// **'No Data Found!'**
  String get noDataFoundText;

  /// No description provided for @noRecordFoundText.
  ///
  /// In en, this message translates to:
  /// **'No records found'**
  String get noRecordFoundText;

  /// No description provided for @noResultFoundText.
  ///
  /// In en, this message translates to:
  /// **'No result found for'**
  String get noResultFoundText;

  /// No description provided for @collectionStatusTextText.
  ///
  /// In en, this message translates to:
  /// **'CollectionStatus'**
  String get collectionStatusTextText;

  /// No description provided for @frequencyTextText.
  ///
  /// In en, this message translates to:
  /// **'Frequency of payments'**
  String get frequencyTextText;

  /// No description provided for @lastThreeMonthNoMovementTextText.
  ///
  /// In en, this message translates to:
  /// **'Last 3 months no movement'**
  String get lastThreeMonthNoMovementTextText;

  /// No description provided for @addContactNumberText.
  ///
  /// In en, this message translates to:
  /// **'Add contact number'**
  String get addContactNumberText;

  /// No description provided for @wrongContactNumberText.
  ///
  /// In en, this message translates to:
  /// **'Wrong contact no.'**
  String get wrongContactNumberText;

  /// No description provided for @addAddressText.
  ///
  /// In en, this message translates to:
  /// **'Add address'**
  String get addAddressText;

  /// No description provided for @callSuccessfullyPlacedText.
  ///
  /// In en, this message translates to:
  /// **'Call successfully placed'**
  String get callSuccessfullyPlacedText;

  /// No description provided for @hpaText.
  ///
  /// In en, this message translates to:
  /// **'HPA'**
  String get hpaText;

  /// No description provided for @soaText.
  ///
  /// In en, this message translates to:
  /// **'SOA'**
  String get soaText;

  /// No description provided for @clusterIdTotalAccountsText.
  ///
  /// In en, this message translates to:
  /// **'Cluster ID (Total # of Accounts)'**
  String get clusterIdTotalAccountsText;

  /// No description provided for @amountText.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountText;

  /// No description provided for @clearAllText.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAllText;

  /// No description provided for @currentlyYouAreInOfflineModeText.
  ///
  /// In en, this message translates to:
  /// **'Currently you are in an Offline Mode.'**
  String get currentlyYouAreInOfflineModeText;

  /// No description provided for @callInProgressText.
  ///
  /// In en, this message translates to:
  /// **'Call In Progress'**
  String get callInProgressText;

  /// No description provided for @printReceiptText.
  ///
  /// In en, this message translates to:
  /// **'Print receipt'**
  String get printReceiptText;

  /// No description provided for @resendReceiptText.
  ///
  /// In en, this message translates to:
  /// **'Resend receipt'**
  String get resendReceiptText;

  /// No description provided for @bdDateText.
  ///
  /// In en, this message translates to:
  /// **'BD Date'**
  String get bdDateText;

  /// No description provided for @lastVisitAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Last visit address'**
  String get lastVisitAddressTitle;

  /// No description provided for @lastReceiptGeneratedAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Last receipt generation address'**
  String get lastReceiptGeneratedAddressTitle;

  /// No description provided for @viewOnMap.
  ///
  /// In en, this message translates to:
  /// **'View on map'**
  String get viewOnMap;

  /// No description provided for @noNavigationAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Navigation App not found'**
  String get noNavigationAppTitle;

  /// No description provided for @noNavigationAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Please install any navigation application to proceed further.'**
  String get noNavigationAppMessage;

  /// No description provided for @selectAddress.
  ///
  /// In en, this message translates to:
  /// **'Select Address'**
  String get selectAddress;

  /// No description provided for @navigate.
  ///
  /// In en, this message translates to:
  /// **'Navigate'**
  String get navigate;

  /// No description provided for @loadingText.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loadingText;

  /// No description provided for @noaddressforBorrower.
  ///
  /// In en, this message translates to:
  /// **'No address details exists for Borrower'**
  String get noaddressforBorrower;

  /// No description provided for @wrongContactAddress.
  ///
  /// In en, this message translates to:
  /// **'Wrong contact address.'**
  String get wrongContactAddress;

  /// No description provided for @noMobileNumberforWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'No mobile number exists to contact borrower via WhatsApp'**
  String get noMobileNumberforWhatsApp;

  /// No description provided for @noMobileNumberforSms.
  ///
  /// In en, this message translates to:
  /// **'No mobile number exists to contact borrower via SMS'**
  String get noMobileNumberforSms;

  /// No description provided for @accountHolderNameCannotMoreThan255Digits.
  ///
  /// In en, this message translates to:
  /// **'Account holder name cannot be more than 255 characters.'**
  String get accountHolderNameCannotMoreThan255Digits;

  /// No description provided for @loanRecallNoticeText.
  ///
  /// In en, this message translates to:
  /// **'Loan recall notice'**
  String get loanRecallNoticeText;

  /// No description provided for @demandNoticeText.
  ///
  /// In en, this message translates to:
  /// **'Demand notice'**
  String get demandNoticeText;

  /// No description provided for @arbitrationNoticeText.
  ///
  /// In en, this message translates to:
  /// **'Arbitration notice'**
  String get arbitrationNoticeText;

  /// No description provided for @permanentAddressLabelText.
  ///
  /// In en, this message translates to:
  /// **'Permanent Address'**
  String get permanentAddressLabelText;

  /// No description provided for @currentAddressLabelText.
  ///
  /// In en, this message translates to:
  /// **'Current Address'**
  String get currentAddressLabelText;

  /// No description provided for @officeAddressLabelText.
  ///
  /// In en, this message translates to:
  /// **'Office Address'**
  String get officeAddressLabelText;

  /// No description provided for @selectBankAccount.
  ///
  /// In en, this message translates to:
  /// **'Select Bank Account'**
  String get selectBankAccount;

  /// No description provided for @selectRepaymentBankAccount.
  ///
  /// In en, this message translates to:
  /// **'Select repayment bank account'**
  String get selectRepaymentBankAccount;

  /// No description provided for @participatingBanksList.
  ///
  /// In en, this message translates to:
  /// **'Participating banks list - E-nach/E-mandate/UPI'**
  String get participatingBanksList;

  /// No description provided for @customersAccountWillBeCredited.
  ///
  /// In en, this message translates to:
  /// **'Customer’s account will be credited with ₹1.00,  which will be reversed.'**
  String get customersAccountWillBeCredited;

  /// No description provided for @addNewAccount.
  ///
  /// In en, this message translates to:
  /// **'Add New Account'**
  String get addNewAccount;

  /// No description provided for @proceed.
  ///
  /// In en, this message translates to:
  /// **'Proceed'**
  String get proceed;

  /// No description provided for @bankName.
  ///
  /// In en, this message translates to:
  /// **'Bank name'**
  String get bankName;

  /// No description provided for @accountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account number'**
  String get accountNumber;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @addNewAccountText.
  ///
  /// In en, this message translates to:
  /// **'Add new account'**
  String get addNewAccountText;

  /// No description provided for @typeOfCustomer.
  ///
  /// In en, this message translates to:
  /// **'Type of customer'**
  String get typeOfCustomer;

  /// No description provided for @ifscCode.
  ///
  /// In en, this message translates to:
  /// **'IFSC code'**
  String get ifscCode;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirmAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'Confirm account number'**
  String get confirmAccountNumber;

  /// No description provided for @accountHolderName.
  ///
  /// In en, this message translates to:
  /// **'Account holder name'**
  String get accountHolderName;

  /// No description provided for @accountType.
  ///
  /// In en, this message translates to:
  /// **'Account type'**
  String get accountType;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @registerNach.
  ///
  /// In en, this message translates to:
  /// **'Register NACH (Inactive)'**
  String get registerNach;

  /// No description provided for @beneficiaryName.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary Name: '**
  String get beneficiaryName;

  /// No description provided for @accountStatus.
  ///
  /// In en, this message translates to:
  /// **'Account Status: '**
  String get accountStatus;

  /// No description provided for @changeAccount.
  ///
  /// In en, this message translates to:
  /// **'Change account'**
  String get changeAccount;

  /// No description provided for @pennyDropCheckBoxText.
  ///
  /// In en, this message translates to:
  /// **'I hereby declare that I have verified the above mentioned Bank account details belong to the applicant'**
  String get pennyDropCheckBoxText;

  /// No description provided for @pennyDropSuccess.
  ///
  /// In en, this message translates to:
  /// **'Penny drop successful!'**
  String get pennyDropSuccess;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @provideOtherBank.
  ///
  /// In en, this message translates to:
  /// **'Provide other bank account details.'**
  String get provideOtherBank;

  /// No description provided for @nameMismatchFound.
  ///
  /// In en, this message translates to:
  /// **'Name Mismatch found'**
  String get nameMismatchFound;

  /// No description provided for @inactiveAccount.
  ///
  /// In en, this message translates to:
  /// **'Inactive Account'**
  String get inactiveAccount;

  /// No description provided for @pleaseTryAfterSomeTime.
  ///
  /// In en, this message translates to:
  /// **'Please try after some time'**
  String get pleaseTryAfterSomeTime;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @achMandate.
  ///
  /// In en, this message translates to:
  /// **'ACH Mandate'**
  String get achMandate;

  /// No description provided for @eMandate.
  ///
  /// In en, this message translates to:
  /// **'E-Mandate'**
  String get eMandate;

  /// No description provided for @eNach.
  ///
  /// In en, this message translates to:
  /// **'E-Nach'**
  String get eNach;

  /// No description provided for @scanNach.
  ///
  /// In en, this message translates to:
  /// **'Scan Nach'**
  String get scanNach;

  /// No description provided for @upi.
  ///
  /// In en, this message translates to:
  /// **'UPI'**
  String get upi;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumber;

  /// No description provided for @eMandateENachUPILinkText.
  ///
  /// In en, this message translates to:
  /// **'For E-mandate/ E-NACH/ UPI we will trigger a link to the customer\'s selected and registered mobile number.'**
  String get eMandateENachUPILinkText;

  /// No description provided for @nachForm.
  ///
  /// In en, this message translates to:
  /// **'NACH Form'**
  String get nachForm;

  /// No description provided for @uploadNachForm.
  ///
  /// In en, this message translates to:
  /// **'Upload NACH form'**
  String get uploadNachForm;

  /// No description provided for @uploadBankStatementCancelledCheque.
  ///
  /// In en, this message translates to:
  /// **'Upload Bank Statement/Cancelled Cheque'**
  String get uploadBankStatementCancelledCheque;

  /// No description provided for @bankStatementCancelledCheque.
  ///
  /// In en, this message translates to:
  /// **'Bank Statement/Cancelled Cheque'**
  String get bankStatementCancelledCheque;

  /// No description provided for @documentsUploadedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Documents uploaded successfully.'**
  String get documentsUploadedSuccessfully;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @yourScanProcessHasBeenInitiatedUpdatedDays.
  ///
  /// In en, this message translates to:
  /// **'Your Scan NACH process \n has been initiated . \n Details will be updated in XX days'**
  String get yourScanProcessHasBeenInitiatedUpdatedDays;

  /// No description provided for @selectAchMandate.
  ///
  /// In en, this message translates to:
  /// **'Select mode for ACH mandate'**
  String get selectAchMandate;

  /// No description provided for @reason.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reason;

  /// No description provided for @signatureMismatched.
  ///
  /// In en, this message translates to:
  /// **'Signature mismatched'**
  String get signatureMismatched;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @rectify.
  ///
  /// In en, this message translates to:
  /// **'Rectify'**
  String get rectify;

  /// No description provided for @mandateRectification.
  ///
  /// In en, this message translates to:
  /// **'Mandate Rectification'**
  String get mandateRectification;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @linkSentToRegisteredMobile.
  ///
  /// In en, this message translates to:
  /// **'Link is sent to the selected/registered mobile number'**
  String get linkSentToRegisteredMobile;

  /// No description provided for @okText.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get okText;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @technicalError.
  ///
  /// In en, this message translates to:
  /// **'Technical error'**
  String get technicalError;

  /// No description provided for @threePlusBrokenPTPs.
  ///
  /// In en, this message translates to:
  /// **'3+ Broken PTPs'**
  String get threePlusBrokenPTPs;

  /// No description provided for @eMandatePending.
  ///
  /// In en, this message translates to:
  /// **'E-Mandate Pending'**
  String get eMandatePending;

  /// No description provided for @eMandateDeclined.
  ///
  /// In en, this message translates to:
  /// **'E-Mandate Declined'**
  String get eMandateDeclined;

  /// No description provided for @beneficiaryAccountNo.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary Account No'**
  String get beneficiaryAccountNo;

  /// No description provided for @mandateSetUpOnTheSameAccount.
  ///
  /// In en, this message translates to:
  /// **'Do you want to proceed with mandate set up on the same account?'**
  String get mandateSetUpOnTheSameAccount;

  /// No description provided for @businessLine.
  ///
  /// In en, this message translates to:
  /// **'Business line: '**
  String get businessLine;

  /// No description provided for @executive.
  ///
  /// In en, this message translates to:
  /// **'Executive'**
  String get executive;

  /// No description provided for @contactNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact number'**
  String get contactNumber;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @alertTextAmountReceived.
  ///
  /// In en, this message translates to:
  /// **'₹. {amount} received on {date}'**
  String alertTextAmountReceived(int amount, String date);

  /// No description provided for @alertTextRepossessionDone.
  ///
  /// In en, this message translates to:
  /// **'Repossession done on {date}'**
  String alertTextRepossessionDone(String date);

  /// No description provided for @alertTextLegalInitiated.
  ///
  /// In en, this message translates to:
  /// **'Legal initiated on {date}'**
  String alertTextLegalInitiated(String date);

  /// No description provided for @linkedLoanHeaderText.
  ///
  /// In en, this message translates to:
  /// **'Total # of Accounts:'**
  String get linkedLoanHeaderText;

  /// No description provided for @postedDate.
  ///
  /// In en, this message translates to:
  /// **'Posted date:'**
  String get postedDate;

  /// No description provided for @settlementOfferAvailable.
  ///
  /// In en, this message translates to:
  /// **'Settlement offer available'**
  String get settlementOfferAvailable;

  /// No description provided for @preApprovedSettlementOfferAvailable.
  ///
  /// In en, this message translates to:
  /// **'Pre-approved settlement offer available'**
  String get preApprovedSettlementOfferAvailable;

  /// No description provided for @settlementValidTill.
  ///
  /// In en, this message translates to:
  /// **'Settlement valid till'**
  String get settlementValidTill;

  /// No description provided for @legalInitiated.
  ///
  /// In en, this message translates to:
  /// **'Legal initiated'**
  String get legalInitiated;

  /// No description provided for @repossessionDone.
  ///
  /// In en, this message translates to:
  /// **'Repossession done'**
  String get repossessionDone;

  /// No description provided for @on.
  ///
  /// In en, this message translates to:
  /// **'on'**
  String get on;

  /// No description provided for @aicChargesPending.
  ///
  /// In en, this message translates to:
  /// **'AIC charges Pending'**
  String get aicChargesPending;

  /// No description provided for @penalChargesPending.
  ///
  /// In en, this message translates to:
  /// **'Penal charges Pending'**
  String get penalChargesPending;

  /// No description provided for @totalAicOf.
  ///
  /// In en, this message translates to:
  /// **'Total AIC of'**
  String get totalAicOf;

  /// No description provided for @totalPenalChargesOf.
  ///
  /// In en, this message translates to:
  /// **'Total Penal Charges of'**
  String get totalPenalChargesOf;

  /// No description provided for @pendingFoCustomer.
  ///
  /// In en, this message translates to:
  /// **'pending for this customer'**
  String get pendingFoCustomer;

  /// No description provided for @viewLinkedLoanUpdates.
  ///
  /// In en, this message translates to:
  /// **'View linked loan updates'**
  String get viewLinkedLoanUpdates;

  /// No description provided for @srpTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggested route plan'**
  String get srpTitle;

  /// No description provided for @yourLocation.
  ///
  /// In en, this message translates to:
  /// **'Your location'**
  String get yourLocation;

  /// No description provided for @eNachAdditionalText.
  ///
  /// In en, this message translates to:
  /// **'Details for e-NACH will be updated in 2-3 days post customer action'**
  String get eNachAdditionalText;

  /// No description provided for @focusCustomer.
  ///
  /// In en, this message translates to:
  /// **'Focus Customer'**
  String get focusCustomer;

  /// No description provided for @viewReceiptText.
  ///
  /// In en, this message translates to:
  /// **'View receipt'**
  String get viewReceiptText;

  /// No description provided for @penalChargesText.
  ///
  /// In en, this message translates to:
  /// **'Penal Charges:'**
  String get penalChargesText;
}

class _AllocatedAccountLocalizationsDelegate
    extends LocalizationsDelegate<AllocatedAccountLocalizations> {
  const _AllocatedAccountLocalizationsDelegate();

  @override
  Future<AllocatedAccountLocalizations> load(Locale locale) {
    return SynchronousFuture<AllocatedAccountLocalizations>(
        lookupAllocatedAccountLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AllocatedAccountLocalizationsDelegate old) => false;
}

AllocatedAccountLocalizations lookupAllocatedAccountLocalizations(
    Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AllocatedAccountLocalizationsEn();
  }

  throw FlutterError(
      'AllocatedAccountLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
