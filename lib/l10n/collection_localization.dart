import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'collection_localization_en.dart';

/// Callers can lookup localized strings with an instance of CollectionLocalization
/// returned by `CollectionLocalization.of(context)`.
///
/// Applications need to include `CollectionLocalization.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/collection_localization.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CollectionLocalization.localizationsDelegates,
///   supportedLocales: CollectionLocalization.supportedLocales,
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
/// be consistent with the languages listed in the CollectionLocalization.supportedLocales
/// property.
abstract class CollectionLocalization {
  CollectionLocalization(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CollectionLocalization of(BuildContext context) {
    return Localizations.of<CollectionLocalization>(context, CollectionLocalization)!;
  }

  static const LocalizationsDelegate<CollectionLocalization> delegate = _CollectionLocalizationDelegate();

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

  /// No description provided for @riskRatingVeryHigh.
  ///
  /// In en, this message translates to:
  /// **'Very High Risk'**
  String get riskRatingVeryHigh;

  /// No description provided for @riskRatingHigh.
  ///
  /// In en, this message translates to:
  /// **'High Risk'**
  String get riskRatingHigh;

  /// No description provided for @riskRatingMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium Risk'**
  String get riskRatingMedium;

  /// No description provided for @riskRatingVeryLow.
  ///
  /// In en, this message translates to:
  /// **'Very Low Risk'**
  String get riskRatingVeryLow;

  /// No description provided for @riskRatingLow.
  ///
  /// In en, this message translates to:
  /// **'Low Risk'**
  String get riskRatingLow;

  /// No description provided for @packageName.
  ///
  /// In en, this message translates to:
  /// **'fos_collection'**
  String get packageName;

  /// No description provided for @allocatedAccounts.
  ///
  /// In en, this message translates to:
  /// **'Allocated Accounts'**
  String get allocatedAccounts;

  /// No description provided for @disposalLossAmount.
  ///
  /// In en, this message translates to:
  /// **'DL Amount:'**
  String get disposalLossAmount;

  /// No description provided for @overdueDemand.
  ///
  /// In en, this message translates to:
  /// **'Overdue Demand:'**
  String get overdueDemand;

  /// No description provided for @currentDemand.
  ///
  /// In en, this message translates to:
  /// **'Current Demand:'**
  String get currentDemand;

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'Due Date'**
  String get dueDate;

  /// No description provided for @openingDPD.
  ///
  /// In en, this message translates to:
  /// **'Opening DPD (Ageing)'**
  String get openingDPD;

  /// No description provided for @currentDPD.
  ///
  /// In en, this message translates to:
  /// **'Current DPD (Ageing)'**
  String get currentDPD;

  /// No description provided for @badDebtDate.
  ///
  /// In en, this message translates to:
  /// **'Bad Debt Date'**
  String get badDebtDate;

  /// No description provided for @dlDate.
  ///
  /// In en, this message translates to:
  /// **'DL Date'**
  String get dlDate;

  /// No description provided for @lastEmiDate.
  ///
  /// In en, this message translates to:
  /// **'Last EMI Date'**
  String get lastEmiDate;

  /// No description provided for @hpa.
  ///
  /// In en, this message translates to:
  /// **'HPA'**
  String get hpa;

  /// No description provided for @ccReferred.
  ///
  /// In en, this message translates to:
  /// **'CC Referred'**
  String get ccReferred;

  /// No description provided for @cases.
  ///
  /// In en, this message translates to:
  /// **'Cases'**
  String get cases;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @veryLowRisk.
  ///
  /// In en, this message translates to:
  /// **'very low risk'**
  String get veryLowRisk;

  /// No description provided for @lowRisk.
  ///
  /// In en, this message translates to:
  /// **'low risk'**
  String get lowRisk;

  /// No description provided for @mediumRisk.
  ///
  /// In en, this message translates to:
  /// **'medium risk'**
  String get mediumRisk;

  /// No description provided for @highRisk.
  ///
  /// In en, this message translates to:
  /// **'high risk'**
  String get highRisk;

  /// No description provided for @veryHighRisk.
  ///
  /// In en, this message translates to:
  /// **'very high risk'**
  String get veryHighRisk;

  /// No description provided for @nodataFound.
  ///
  /// In en, this message translates to:
  /// **'No Data Found'**
  String get nodataFound;

  /// No description provided for @menuIconLabel.
  ///
  /// In en, this message translates to:
  /// **'menuIcon'**
  String get menuIconLabel;

  /// No description provided for @lastSyncOn.
  ///
  /// In en, this message translates to:
  /// **'Last Sync on :'**
  String get lastSyncOn;

  /// No description provided for @currentlyYouAreOffline.
  ///
  /// In en, this message translates to:
  /// **'Currently you are in an Offline Mode.'**
  String get currentlyYouAreOffline;

  /// No description provided for @searchFieldHintText.
  ///
  /// In en, this message translates to:
  /// **'Search using HPA & Vehicle no.'**
  String get searchFieldHintText;

  /// No description provided for @searchWidgetSearchIconKey.
  ///
  /// In en, this message translates to:
  /// **'search_widget_search_icon'**
  String get searchWidgetSearchIconKey;

  /// No description provided for @accountDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Account Details'**
  String get accountDetailsTitle;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @sms.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get sms;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @viewStatCard.
  ///
  /// In en, this message translates to:
  /// **'View Stat\nCard'**
  String get viewStatCard;

  /// No description provided for @recordPtp.
  ///
  /// In en, this message translates to:
  /// **'Record\nPTP/MOM'**
  String get recordPtp;

  /// No description provided for @collectPayment.
  ///
  /// In en, this message translates to:
  /// **'Collect payment'**
  String get collectPayment;

  /// No description provided for @paymentLink.
  ///
  /// In en, this message translates to:
  /// **'Payment\nlink'**
  String get paymentLink;

  /// No description provided for @borrowerTitle.
  ///
  /// In en, this message translates to:
  /// **'Basic Profile'**
  String get borrowerTitle;

  /// No description provided for @coBorrowerTitle.
  ///
  /// In en, this message translates to:
  /// **'CoBorrower'**
  String get coBorrowerTitle;

  /// No description provided for @guarantorTitle.
  ///
  /// In en, this message translates to:
  /// **'Guarantor'**
  String get guarantorTitle;

  /// No description provided for @borrowerLabel.
  ///
  /// In en, this message translates to:
  /// **'Borrower/Co-Borrower/Guarantor'**
  String get borrowerLabel;

  /// No description provided for @paymentDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Loan Details'**
  String get paymentDetailsLabel;

  /// No description provided for @vehicleDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Vehicle/Collateral Details'**
  String get vehicleDetailsLabel;

  /// No description provided for @linkedLoanDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Linked Loan Details'**
  String get linkedLoanDetailsLabel;

  /// No description provided for @legalHistoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Legal History'**
  String get legalHistoryLabel;

  /// No description provided for @paymentHistoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get paymentHistoryLabel;

  /// No description provided for @locationHistoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Location History'**
  String get locationHistoryLabel;

  /// No description provided for @bureauHistoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Bureau History'**
  String get bureauHistoryLabel;

  /// No description provided for @failedText.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong !...'**
  String get failedText;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No Data Found!'**
  String get noDataFound;

  /// No description provided for @lineOfBusiness.
  ///
  /// In en, this message translates to:
  /// **'Line of business'**
  String get lineOfBusiness;

  /// No description provided for @contractType.
  ///
  /// In en, this message translates to:
  /// **'Contract type'**
  String get contractType;

  /// No description provided for @loanDate.
  ///
  /// In en, this message translates to:
  /// **'Loan date'**
  String get loanDate;

  /// No description provided for @loanAmount.
  ///
  /// In en, this message translates to:
  /// **'Loan amount'**
  String get loanAmount;

  /// No description provided for @noOfInstallments.
  ///
  /// In en, this message translates to:
  /// **'No of installments'**
  String get noOfInstallments;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @nextInstallmentAmount.
  ///
  /// In en, this message translates to:
  /// **'Next installment amount'**
  String get nextInstallmentAmount;

  /// No description provided for @nextInstallmentDate.
  ///
  /// In en, this message translates to:
  /// **'Next installment date'**
  String get nextInstallmentDate;

  /// No description provided for @futureSOH.
  ///
  /// In en, this message translates to:
  /// **'Future SOH'**
  String get futureSOH;

  /// No description provided for @contractStatus.
  ///
  /// In en, this message translates to:
  /// **'Contract status'**
  String get contractStatus;

  /// No description provided for @peakAgeing.
  ///
  /// In en, this message translates to:
  /// **'Peak ageing'**
  String get peakAgeing;

  /// No description provided for @amountCollectedTillDate.
  ///
  /// In en, this message translates to:
  /// **'Amount collected till date'**
  String get amountCollectedTillDate;

  /// No description provided for @noOfInstallmentsPaid.
  ///
  /// In en, this message translates to:
  /// **'No of installments paid'**
  String get noOfInstallmentsPaid;

  /// No description provided for @totalOverdue.
  ///
  /// In en, this message translates to:
  /// **'Total overdue'**
  String get totalOverdue;

  /// No description provided for @chequeReturnCharges.
  ///
  /// In en, this message translates to:
  /// **'Cheque return charges'**
  String get chequeReturnCharges;

  /// No description provided for @legalCharges.
  ///
  /// In en, this message translates to:
  /// **'Legal charges'**
  String get legalCharges;

  /// No description provided for @vehicleReleaseCharges.
  ///
  /// In en, this message translates to:
  /// **'Vehicle release charges'**
  String get vehicleReleaseCharges;

  /// No description provided for @cashHandlingCharges.
  ///
  /// In en, this message translates to:
  /// **'Cash handling charges'**
  String get cashHandlingCharges;

  /// No description provided for @npaCategory.
  ///
  /// In en, this message translates to:
  /// **'NPA category'**
  String get npaCategory;

  /// No description provided for @disposalLossDate.
  ///
  /// In en, this message translates to:
  /// **'Disposal loss date'**
  String get disposalLossDate;

  /// No description provided for @deliquencyString.
  ///
  /// In en, this message translates to:
  /// **'Deliquency string\n(last 6 months)'**
  String get deliquencyString;

  /// No description provided for @collectionPropensity.
  ///
  /// In en, this message translates to:
  /// **'Collection propensity'**
  String get collectionPropensity;

  /// No description provided for @repaymentScheduleView.
  ///
  /// In en, this message translates to:
  /// **'Repayment schedule'**
  String get repaymentScheduleView;

  /// No description provided for @repaymentScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Repayment Schedule'**
  String get repaymentScheduleTitle;

  /// No description provided for @backButton.
  ///
  /// In en, this message translates to:
  /// **'backButton'**
  String get backButton;

  /// No description provided for @offUsLastPaymentDate.
  ///
  /// In en, this message translates to:
  /// **'Off-us last payment date'**
  String get offUsLastPaymentDate;

  /// No description provided for @offUsPaymentAmount.
  ///
  /// In en, this message translates to:
  /// **'Off-us payment amount'**
  String get offUsPaymentAmount;

  /// No description provided for @offUsDefaultDate.
  ///
  /// In en, this message translates to:
  /// **'Off-us default date'**
  String get offUsDefaultDate;

  /// No description provided for @offUsDefaultDPD.
  ///
  /// In en, this message translates to:
  /// **'Off-us default DPD'**
  String get offUsDefaultDPD;

  /// No description provided for @productType.
  ///
  /// In en, this message translates to:
  /// **'Product type'**
  String get productType;

  /// No description provided for @writtenOff.
  ///
  /// In en, this message translates to:
  /// **'Written off'**
  String get writtenOff;

  /// No description provided for @suitFiledAndWilfulDefaulter.
  ///
  /// In en, this message translates to:
  /// **'Suit field & wilful defaulter'**
  String get suitFiledAndWilfulDefaulter;

  /// No description provided for @bureauAddress.
  ///
  /// In en, this message translates to:
  /// **'Bureau address'**
  String get bureauAddress;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @bureauContactDetails.
  ///
  /// In en, this message translates to:
  /// **'Bureau contact details'**
  String get bureauContactDetails;

  /// No description provided for @businessLine.
  ///
  /// In en, this message translates to:
  /// **'Business\nline'**
  String get businessLine;

  /// No description provided for @noOfAccounts.
  ///
  /// In en, this message translates to:
  /// **'No. of\naccounts'**
  String get noOfAccounts;

  /// No description provided for @npcBdDlCaseCount.
  ///
  /// In en, this message translates to:
  /// **'NPC/BD/DL case count'**
  String get npcBdDlCaseCount;

  /// No description provided for @amountOverdue.
  ///
  /// In en, this message translates to:
  /// **'Amount overdue'**
  String get amountOverdue;

  /// No description provided for @bureauContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Bureau Contact'**
  String get bureauContactTitle;

  /// No description provided for @dueDay.
  ///
  /// In en, this message translates to:
  /// **'Due day'**
  String get dueDay;

  /// No description provided for @installmentAmount.
  ///
  /// In en, this message translates to:
  /// **'Installment amount'**
  String get installmentAmount;

  /// No description provided for @installmentNo.
  ///
  /// In en, this message translates to:
  /// **'Installment No'**
  String get installmentNo;

  /// No description provided for @installmentDate.
  ///
  /// In en, this message translates to:
  /// **'Installment Date'**
  String get installmentDate;

  /// No description provided for @installmentType.
  ///
  /// In en, this message translates to:
  /// **'Instalment Type'**
  String get installmentType;

  /// No description provided for @amountFinanced.
  ///
  /// In en, this message translates to:
  /// **'Amount Financed'**
  String get amountFinanced;

  /// No description provided for @tenure.
  ///
  /// In en, this message translates to:
  /// **'Tenure (months)'**
  String get tenure;

  /// No description provided for @rate.
  ///
  /// In en, this message translates to:
  /// **'Rate (%)'**
  String get rate;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @rcNoSerialNo.
  ///
  /// In en, this message translates to:
  /// **'RC no./Serial no.'**
  String get rcNoSerialNo;

  /// No description provided for @rcUpdated.
  ///
  /// In en, this message translates to:
  /// **'RC updated'**
  String get rcUpdated;

  /// No description provided for @colorOfVehicle.
  ///
  /// In en, this message translates to:
  /// **'Color of vehicle'**
  String get colorOfVehicle;

  /// No description provided for @manufacturingYear.
  ///
  /// In en, this message translates to:
  /// **'Manufacturing year'**
  String get manufacturingYear;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @filterAndSort.
  ///
  /// In en, this message translates to:
  /// **'Filter & Sort'**
  String get filterAndSort;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAll;

  /// No description provided for @selectAContact.
  ///
  /// In en, this message translates to:
  /// **'Select one contact number'**
  String get selectAContact;

  /// No description provided for @primaryContact.
  ///
  /// In en, this message translates to:
  /// **'Primary contact no.'**
  String get primaryContact;

  /// No description provided for @alternateContact.
  ///
  /// In en, this message translates to:
  /// **'Alternate contact no.'**
  String get alternateContact;

  /// No description provided for @callNow.
  ///
  /// In en, this message translates to:
  /// **'Call Now'**
  String get callNow;

  /// No description provided for @smsNow.
  ///
  /// In en, this message translates to:
  /// **'SMS Now'**
  String get smsNow;

  /// No description provided for @whatsappNow.
  ///
  /// In en, this message translates to:
  /// **'Whatsapp Now'**
  String get whatsappNow;

  /// No description provided for @phoneCallAction.
  ///
  /// In en, this message translates to:
  /// **'tel://'**
  String get phoneCallAction;

  /// No description provided for @registered.
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get registered;

  /// No description provided for @business.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get business;

  /// No description provided for @office.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get office;

  /// No description provided for @permanent.
  ///
  /// In en, this message translates to:
  /// **'Permanent'**
  String get permanent;

  /// No description provided for @currentAddress.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get currentAddress;

  /// No description provided for @primary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get primary;

  /// No description provided for @alternateNumber.
  ///
  /// In en, this message translates to:
  /// **'Alternate Number'**
  String get alternateNumber;

  /// No description provided for @officeNumber.
  ///
  /// In en, this message translates to:
  /// **'Office Number'**
  String get officeNumber;

  /// No description provided for @representativeMobileNo.
  ///
  /// In en, this message translates to:
  /// **'Representative Number'**
  String get representativeMobileNo;

  /// No description provided for @mobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile'**
  String get mobile;

  /// No description provided for @aicText.
  ///
  /// In en, this message translates to:
  /// **'AIC'**
  String get aicText;

  /// No description provided for @rollBackText.
  ///
  /// In en, this message translates to:
  /// **'Rollback'**
  String get rollBackText;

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

  /// No description provided for @newAllocationText.
  ///
  /// In en, this message translates to:
  /// **'New Allocations'**
  String get newAllocationText;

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

  /// No description provided for @approvedSettlementText.
  ///
  /// In en, this message translates to:
  /// **'Settlement approved'**
  String get approvedSettlementText;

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

  /// No description provided for @stabilisedText.
  ///
  /// In en, this message translates to:
  /// **'Stabilized'**
  String get stabilisedText;

  /// No description provided for @partiallyPaidText.
  ///
  /// In en, this message translates to:
  /// **'Partially Paid'**
  String get partiallyPaidText;

  /// No description provided for @lastTwoMonthNoMovementText.
  ///
  /// In en, this message translates to:
  /// **'Last 2 months no movement'**
  String get lastTwoMonthNoMovementText;

  /// No description provided for @frequencyText.
  ///
  /// In en, this message translates to:
  /// **'Frequency of payments'**
  String get frequencyText;

  /// No description provided for @lastThreeMonthNoMovementText.
  ///
  /// In en, this message translates to:
  /// **'Last 3 months no movement'**
  String get lastThreeMonthNoMovementText;
}

class _CollectionLocalizationDelegate extends LocalizationsDelegate<CollectionLocalization> {
  const _CollectionLocalizationDelegate();

  @override
  Future<CollectionLocalization> load(Locale locale) {
    return SynchronousFuture<CollectionLocalization>(lookupCollectionLocalization(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CollectionLocalizationDelegate old) => false;
}

CollectionLocalization lookupCollectionLocalization(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return CollectionLocalizationEn();
  }

  throw FlutterError(
    'CollectionLocalization.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
