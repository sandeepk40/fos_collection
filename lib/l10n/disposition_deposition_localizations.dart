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
  DispositionAndDepositionLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static DispositionAndDepositionLocalizations of(BuildContext context) {
    return Localizations.of<DispositionAndDepositionLocalizations>(
        context, DispositionAndDepositionLocalizations)!;
  }

  static const LocalizationsDelegate<DispositionAndDepositionLocalizations>
      delegate = _DispositionAndDepositionLocalizationsDelegate();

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

  /// No description provided for @bankBranchDepositionTitleText.
  ///
  /// In en, this message translates to:
  /// **'Bank/Branch Deposition'**
  String get bankBranchDepositionTitleText;

  /// No description provided for @payInSlipNumberText.
  ///
  /// In en, this message translates to:
  /// **'Pay-In slip no.'**
  String get payInSlipNumberText;

  /// No description provided for @payInSlipAmountText.
  ///
  /// In en, this message translates to:
  /// **'Pay-In slip amount.'**
  String get payInSlipAmountText;

  /// No description provided for @totalNumberOfReceiptsText.
  ///
  /// In en, this message translates to:
  /// **'Total no. of receipts'**
  String get totalNumberOfReceiptsText;

  /// No description provided for @placeOfDepositText.
  ///
  /// In en, this message translates to:
  /// **'Place of deposit'**
  String get placeOfDepositText;

  /// No description provided for @bankAccountText.
  ///
  /// In en, this message translates to:
  /// **'Bank account'**
  String get bankAccountText;

  /// No description provided for @branchText.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get branchText;

  /// No description provided for @selectBranchText.
  ///
  /// In en, this message translates to:
  /// **'Select Branch'**
  String get selectBranchText;

  /// No description provided for @acknowledgementSlipText.
  ///
  /// In en, this message translates to:
  /// **'Acknowledgment slip'**
  String get acknowledgementSlipText;

  /// No description provided for @acknowledgmentImageTooltipText.
  ///
  /// In en, this message translates to:
  /// **'Acceptable file formats: .pdf, .jpeg, .png, .tiff.'**
  String get acknowledgmentImageTooltipText;

  /// No description provided for @ensurePISAmountCorrectText.
  ///
  /// In en, this message translates to:
  /// **'Ensure the pay-in slip amount and acknowledgement slip is Correct'**
  String get ensurePISAmountCorrectText;

  /// No description provided for @pleaseVisitBranchForSubmissionText.
  ///
  /// In en, this message translates to:
  /// **'Please visit branch for submission of bank acknowledgement copy'**
  String get pleaseVisitBranchForSubmissionText;

  /// No description provided for @detailsUpdatedSuccessfullyForCashierAckText.
  ///
  /// In en, this message translates to:
  /// **'Details updated successfully for cashier acknowledgement'**
  String get detailsUpdatedSuccessfullyForCashierAckText;

  /// No description provided for @receiptNumberText.
  ///
  /// In en, this message translates to:
  /// **'Receipt Number'**
  String get receiptNumberText;

  /// No description provided for @receiptAmountText.
  ///
  /// In en, this message translates to:
  /// **'Receipt Amount'**
  String get receiptAmountText;

  /// No description provided for @collectPaymentText.
  ///
  /// In en, this message translates to:
  /// **'Collect payment'**
  String get collectPaymentText;

  /// No description provided for @customerNameText.
  ///
  /// In en, this message translates to:
  /// **'Customer Name'**
  String get customerNameText;

  /// No description provided for @receiptDateText.
  ///
  /// In en, this message translates to:
  /// **'Receipt Date'**
  String get receiptDateText;

  /// No description provided for @bankText.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bankText;

  /// No description provided for @mmfslBranchText.
  ///
  /// In en, this message translates to:
  /// **'MMFSL Branch'**
  String get mmfslBranchText;

  /// No description provided for @reasonText.
  ///
  /// In en, this message translates to:
  /// **'Reason'**
  String get reasonText;

  /// No description provided for @receiptsText.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get receiptsText;

  /// No description provided for @depositPayInSlipText.
  ///
  /// In en, this message translates to:
  /// **'Deposit pay-in slip'**
  String get depositPayInSlipText;

  /// No description provided for @viewPayInSlipText.
  ///
  /// In en, this message translates to:
  /// **'View all Pay-in Slips'**
  String get viewPayInSlipText;

  /// No description provided for @totalReceiptsText.
  ///
  /// In en, this message translates to:
  /// **'Total receipts'**
  String get totalReceiptsText;

  /// No description provided for @confirmText.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmText;

  /// No description provided for @totalAmountText.
  ///
  /// In en, this message translates to:
  /// **'Total amount'**
  String get totalAmountText;

  /// No description provided for @allPayInSlipsText.
  ///
  /// In en, this message translates to:
  /// **'All Pay-In Slips'**
  String get allPayInSlipsText;

  /// No description provided for @statusText.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusText;

  /// No description provided for @payInSlipDetailText.
  ///
  /// In en, this message translates to:
  /// **'Pay-In Slip Detail'**
  String get payInSlipDetailText;

  /// No description provided for @paymentLinkText.
  ///
  /// In en, this message translates to:
  /// **'Payment Link'**
  String get paymentLinkText;

  /// No description provided for @depositNowText.
  ///
  /// In en, this message translates to:
  /// **'Deposit Now'**
  String get depositNowText;

  /// No description provided for @modeOfContactText.
  ///
  /// In en, this message translates to:
  /// **'Mode of contact'**
  String get modeOfContactText;

  /// No description provided for @alertText.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get alertText;

  /// No description provided for @totalOverdueAmountText.
  ///
  /// In en, this message translates to:
  /// **'Total overdue amount'**
  String get totalOverdueAmountText;

  /// No description provided for @installmentAmountText.
  ///
  /// In en, this message translates to:
  /// **'Installment amount'**
  String get installmentAmountText;

  /// No description provided for @craText.
  ///
  /// In en, this message translates to:
  /// **'CRA'**
  String get craText;

  /// No description provided for @afcText.
  ///
  /// In en, this message translates to:
  /// **'AFC'**
  String get afcText;

  /// No description provided for @amountToBeCalculatedText.
  ///
  /// In en, this message translates to:
  /// **'Amount to be calculated'**
  String get amountToBeCalculatedText;

  /// No description provided for @paymentModeText.
  ///
  /// In en, this message translates to:
  /// **'Payment Mode'**
  String get paymentModeText;

  /// No description provided for @currentDemandText.
  ///
  /// In en, this message translates to:
  /// **'Current demand'**
  String get currentDemandText;

  /// No description provided for @overdueDemandText.
  ///
  /// In en, this message translates to:
  /// **'Overdue demand'**
  String get overdueDemandText;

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

  /// No description provided for @chequeReturnChargesText.
  ///
  /// In en, this message translates to:
  /// **'Cheque return charges'**
  String get chequeReturnChargesText;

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

  /// No description provided for @addedCommentsText.
  ///
  /// In en, this message translates to:
  /// **'Add comments'**
  String get addedCommentsText;

  /// No description provided for @timeText.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeText;

  /// No description provided for @deleteText.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteText;

  /// No description provided for @firText.
  ///
  /// In en, this message translates to:
  /// **'FIR'**
  String get firText;

  /// No description provided for @vehicleImageText.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Image'**
  String get vehicleImageText;

  /// No description provided for @captureDeathCertificatesText.
  ///
  /// In en, this message translates to:
  /// **'Capture death certificate'**
  String get captureDeathCertificatesText;

  /// No description provided for @youHaveUnsavedInformationText.
  ///
  /// In en, this message translates to:
  /// **'You have unsaved information. Are you sure you want to go back?'**
  String get youHaveUnsavedInformationText;

  /// No description provided for @pleaseCompleteDepositionToProceedText.
  ///
  /// In en, this message translates to:
  /// **'Please complete\ndeposition to proceed'**
  String get pleaseCompleteDepositionToProceedText;

  /// No description provided for @cameraText.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get cameraText;

  /// No description provided for @galleryText.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get galleryText;

  /// No description provided for @pdfText.
  ///
  /// In en, this message translates to:
  /// **'Pdf'**
  String get pdfText;

  /// No description provided for @vehicleWithText.
  ///
  /// In en, this message translates to:
  /// **'Vehicle is with'**
  String get vehicleWithText;

  /// No description provided for @proofOfVisitText.
  ///
  /// In en, this message translates to:
  /// **'Proof of visit type'**
  String get proofOfVisitText;

  /// No description provided for @subDispositionText.
  ///
  /// In en, this message translates to:
  /// **'Sub disposition'**
  String get subDispositionText;

  /// No description provided for @imageProofText.
  ///
  /// In en, this message translates to:
  /// **'Image proof'**
  String get imageProofText;

  /// No description provided for @pleaseMentionText.
  ///
  /// In en, this message translates to:
  /// **'Please mention'**
  String get pleaseMentionText;

  /// No description provided for @insuranceClaimFormText.
  ///
  /// In en, this message translates to:
  /// **'Insurance claim form'**
  String get insuranceClaimFormText;

  /// No description provided for @haveYouSeenTheVehicleText.
  ///
  /// In en, this message translates to:
  /// **'Have you seen the vehicle?'**
  String get haveYouSeenTheVehicleText;

  /// No description provided for @haveYouSeenTheInsuranceClaimFormText.
  ///
  /// In en, this message translates to:
  /// **'Have you seen insurance claim form?'**
  String get haveYouSeenTheInsuranceClaimFormText;

  /// No description provided for @haveYouSeenTheFIRText.
  ///
  /// In en, this message translates to:
  /// **'Have you seen the FIR?'**
  String get haveYouSeenTheFIRText;

  /// No description provided for @errorMessagePTPAmountText.
  ///
  /// In en, this message translates to:
  /// **'PTP amount should be greater than 0'**
  String get errorMessagePTPAmountText;

  /// No description provided for @chequeNumberText.
  ///
  /// In en, this message translates to:
  /// **'Cheque number'**
  String get chequeNumberText;

  /// No description provided for @ddNumberText.
  ///
  /// In en, this message translates to:
  /// **'DD number'**
  String get ddNumberText;

  /// No description provided for @ifscCodeText.
  ///
  /// In en, this message translates to:
  /// **'IFSC Code'**
  String get ifscCodeText;

  /// No description provided for @okText.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get okText;

  /// No description provided for @selectOneTaskText.
  ///
  /// In en, this message translates to:
  /// **'Select one Task'**
  String get selectOneTaskText;

  /// No description provided for @issueType.
  ///
  /// In en, this message translates to:
  /// **'Issue Type'**
  String get issueType;

  /// No description provided for @subIssueType.
  ///
  /// In en, this message translates to:
  /// **'Sub Issue Type'**
  String get subIssueType;

  /// No description provided for @addAttachmentText.
  ///
  /// In en, this message translates to:
  /// **'Add Attachment'**
  String get addAttachmentText;

  /// No description provided for @doYouWantToDeleteThisRecordText.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this record?'**
  String get doYouWantToDeleteThisRecordText;

  /// No description provided for @doYouWantToDeleteThisItemText.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this item?'**
  String get doYouWantToDeleteThisItemText;

  /// No description provided for @ticketIdText.
  ///
  /// In en, this message translates to:
  /// **'Ticket ID'**
  String get ticketIdText;

  /// No description provided for @sendPaymentLinkText.
  ///
  /// In en, this message translates to:
  /// **'Send payment link'**
  String get sendPaymentLinkText;

  /// No description provided for @yourTicketHasBeenRaisedSuccessfullyText.
  ///
  /// In en, this message translates to:
  /// **'Your ticket has been raised successfully'**
  String get yourTicketHasBeenRaisedSuccessfullyText;

  /// No description provided for @totalReceivedAmountLessErrorText.
  ///
  /// In en, this message translates to:
  /// **'Total received amount cannot be lesser than total transaction amount'**
  String get totalReceivedAmountLessErrorText;

  /// No description provided for @momRecordedSuccessfullyText.
  ///
  /// In en, this message translates to:
  /// **'MOM recorded successfully.'**
  String get momRecordedSuccessfullyText;

  /// No description provided for @denominationDetailsText.
  ///
  /// In en, this message translates to:
  /// **'Denomination details'**
  String get denominationDetailsText;

  /// No description provided for @instrumentDetailsText.
  ///
  /// In en, this message translates to:
  /// **'Instrument details'**
  String get instrumentDetailsText;

  /// No description provided for @countText.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get countText;

  /// No description provided for @valueText.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get valueText;

  /// No description provided for @transactionTypeText.
  ///
  /// In en, this message translates to:
  /// **'Transaction type'**
  String get transactionTypeText;

  /// No description provided for @totalReceivedAmountText.
  ///
  /// In en, this message translates to:
  /// **'Total received amount'**
  String get totalReceivedAmountText;

  /// No description provided for @totalNoOfNotesCoinsText.
  ///
  /// In en, this message translates to:
  /// **'Total no of notes & coins'**
  String get totalNoOfNotesCoinsText;

  /// No description provided for @totalTransactionAmountText.
  ///
  /// In en, this message translates to:
  /// **'Total transaction amount'**
  String get totalTransactionAmountText;

  /// No description provided for @amountToBeCollectedText.
  ///
  /// In en, this message translates to:
  /// **'Amount to be collected'**
  String get amountToBeCollectedText;

  /// No description provided for @amountToBeReturnedText.
  ///
  /// In en, this message translates to:
  /// **'Amount to be returned'**
  String get amountToBeReturnedText;

  /// No description provided for @accountHolderNameText.
  ///
  /// In en, this message translates to:
  /// **'Account holder name'**
  String get accountHolderNameText;

  /// No description provided for @accountNumberText.
  ///
  /// In en, this message translates to:
  /// **'Account number'**
  String get accountNumberText;

  /// No description provided for @confirmAccountNumberText.
  ///
  /// In en, this message translates to:
  /// **'Confirm account number'**
  String get confirmAccountNumberText;

  /// No description provided for @chequeDateText.
  ///
  /// In en, this message translates to:
  /// **'Cheque date'**
  String get chequeDateText;

  /// No description provided for @ddDateText.
  ///
  /// In en, this message translates to:
  /// **'DD date'**
  String get ddDateText;

  /// No description provided for @cashText.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cashText;

  /// No description provided for @ddText.
  ///
  /// In en, this message translates to:
  /// **'DD'**
  String get ddText;

  /// No description provided for @chequeText.
  ///
  /// In en, this message translates to:
  /// **'Cheque'**
  String get chequeText;

  /// No description provided for @receiptsWithErrorText.
  ///
  /// In en, this message translates to:
  /// **'Receipts with error'**
  String get receiptsWithErrorText;

  /// No description provided for @reportedOnText.
  ///
  /// In en, this message translates to:
  /// **'Reported on'**
  String get reportedOnText;

  /// No description provided for @rejectedPISErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Please resolve rejected receipts to proceed'**
  String get rejectedPISErrorTitle;

  /// No description provided for @rejectedPISErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Fresh deposition is not allowed until you rectify the rejected Pay-in slips.'**
  String get rejectedPISErrorMessage;

  /// No description provided for @rectifyNow.
  ///
  /// In en, this message translates to:
  /// **'Rectify Now'**
  String get rectifyNow;

  /// No description provided for @reportErrorOnReceipt.
  ///
  /// In en, this message translates to:
  /// **'Report error on receipt'**
  String get reportErrorOnReceipt;

  /// No description provided for @infoMsgForErrorOnReceipt.
  ///
  /// In en, this message translates to:
  /// **'Please note that for any receipts marked as error today, you have time until tomorrow to remove the error mark against that receipt and include it for deposition.'**
  String get infoMsgForErrorOnReceipt;

  /// No description provided for @paymentReceiptGeneratedAndMOMRecordedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Payment receipt generated and MOM recorded successfully'**
  String get paymentReceiptGeneratedAndMOMRecordedSuccessfully;

  /// No description provided for @pleaseComeOnlineMsg.
  ///
  /// In en, this message translates to:
  /// **'Please come online to perform deposition.'**
  String get pleaseComeOnlineMsg;

  /// No description provided for @dailyCashLimitErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Installment amount exceeds daily cash collection limit of ₹. {kDailyCashCollectionLimit}. Please use any other payment mode other than cash.'**
  String dailyCashLimitErrorMessage(String kDailyCashCollectionLimit);

  /// No description provided for @consumedLimitErrorText.
  ///
  /// In en, this message translates to:
  /// **'Cluster level cash limit exceeded for this customer. Please collect payment using Cheque/DD or digital mode'**
  String get consumedLimitErrorText;

  /// No description provided for @consumedLimitCollectPaymentCashErrorText.
  ///
  /// In en, this message translates to:
  /// **'Based on cluster cash limit, max. of Rs.{allowedAmount} cash payment is only allowed currently.'**
  String consumedLimitCollectPaymentCashErrorText(String allowedAmount);

  /// No description provided for @ptpMomHistory.
  ///
  /// In en, this message translates to:
  /// **'PTP/MOM history'**
  String get ptpMomHistory;

  /// No description provided for @viewPtpMomHistory.
  ///
  /// In en, this message translates to:
  /// **'View PTP/MOM History'**
  String get viewPtpMomHistory;

  /// No description provided for @ptpHistory.
  ///
  /// In en, this message translates to:
  /// **'PTP history'**
  String get ptpHistory;

  /// No description provided for @allMom.
  ///
  /// In en, this message translates to:
  /// **'All MOM'**
  String get allMom;

  /// No description provided for @disposition.
  ///
  /// In en, this message translates to:
  /// **'Disposition'**
  String get disposition;

  /// No description provided for @ptpMomDetail.
  ///
  /// In en, this message translates to:
  /// **'PTP/MOM detail'**
  String get ptpMomDetail;

  /// No description provided for @hpa.
  ///
  /// In en, this message translates to:
  /// **'HPA'**
  String get hpa;

  /// No description provided for @personContacted.
  ///
  /// In en, this message translates to:
  /// **'Person contacted'**
  String get personContacted;

  /// No description provided for @subDispositionHistoryDetails.
  ///
  /// In en, this message translates to:
  /// **'Sub-disposition '**
  String get subDispositionHistoryDetails;

  /// No description provided for @comments.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get comments;

  /// No description provided for @deathCertificate.
  ///
  /// In en, this message translates to:
  /// **'Death Certificate'**
  String get deathCertificate;

  /// No description provided for @ptpAmount.
  ///
  /// In en, this message translates to:
  /// **'PTP Amount'**
  String get ptpAmount;

  /// No description provided for @ptpTime.
  ///
  /// In en, this message translates to:
  /// **'PTP Time'**
  String get ptpTime;

  /// No description provided for @insuranceImage.
  ///
  /// In en, this message translates to:
  /// **'Insurance Image'**
  String get insuranceImage;

  /// No description provided for @firImage.
  ///
  /// In en, this message translates to:
  /// **'FIR Image'**
  String get firImage;

  /// No description provided for @numberContacted.
  ///
  /// In en, this message translates to:
  /// **'Number contacted'**
  String get numberContacted;

  /// No description provided for @ptpDate.
  ///
  /// In en, this message translates to:
  /// **'PTP Date'**
  String get ptpDate;

  /// No description provided for @followUpDate.
  ///
  /// In en, this message translates to:
  /// **'Follow Up Date'**
  String get followUpDate;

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

  /// No description provided for @na.
  ///
  /// In en, this message translates to:
  /// **'NA'**
  String get na;

  /// No description provided for @addressVisited.
  ///
  /// In en, this message translates to:
  /// **'Address visited'**
  String get addressVisited;

  /// No description provided for @requestForSupervisorVisit.
  ///
  /// In en, this message translates to:
  /// **'Request for supervisor visit'**
  String get requestForSupervisorVisit;

  /// No description provided for @ref.
  ///
  /// In en, this message translates to:
  /// **'REF#'**
  String get ref;

  /// No description provided for @twoPayInSlipsGeneratedSuccessfullyText.
  ///
  /// In en, this message translates to:
  /// **'2 pay-in slips generated successfully'**
  String get twoPayInSlipsGeneratedSuccessfullyText;

  /// No description provided for @cancelPayInSlipsText.
  ///
  /// In en, this message translates to:
  /// **'Cancel Pay-In Slips'**
  String get cancelPayInSlipsText;

  /// No description provided for @cancelPayInSlipText.
  ///
  /// In en, this message translates to:
  /// **'Cancel Pay-In Slip(s)'**
  String get cancelPayInSlipText;

  /// No description provided for @selectAllText.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAllText;

  /// No description provided for @yesCancel.
  ///
  /// In en, this message translates to:
  /// **'Yes, Cancel'**
  String get yesCancel;

  /// No description provided for @cancelPisConfirmationText.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel pay-in slip(s)?'**
  String get cancelPisConfirmationText;

  /// No description provided for @addContactNumber.
  ///
  /// In en, this message translates to:
  /// **'Add Contact Number'**
  String get addContactNumber;

  /// No description provided for @addAddress.
  ///
  /// In en, this message translates to:
  /// **'Add Address'**
  String get addAddress;

  /// No description provided for @locateAddress.
  ///
  /// In en, this message translates to:
  /// **'Locate Address'**
  String get locateAddress;

  /// No description provided for @cashOnline.
  ///
  /// In en, this message translates to:
  /// **'Cash Online'**
  String get cashOnline;

  /// No description provided for @cashOffline.
  ///
  /// In en, this message translates to:
  /// **'Cash Offline'**
  String get cashOffline;

  /// No description provided for @noSearchRecordFoundText.
  ///
  /// In en, this message translates to:
  /// **'No Results Found for'**
  String get noSearchRecordFoundText;

  /// No description provided for @noSearchFoundText.
  ///
  /// In en, this message translates to:
  /// **'No matching items.'**
  String get noSearchFoundText;

  /// No description provided for @selectOneToViewTheirCalendar.
  ///
  /// In en, this message translates to:
  /// **'Select one to view their calendar'**
  String get selectOneToViewTheirCalendar;

  /// No description provided for @viewCalendar.
  ///
  /// In en, this message translates to:
  /// **'View Calendar'**
  String get viewCalendar;

  /// No description provided for @calendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get calendar;

  /// No description provided for @removeReportedError.
  ///
  /// In en, this message translates to:
  /// **'Remove Reported Error'**
  String get removeReportedError;

  /// No description provided for @notaryAgreementText.
  ///
  /// In en, this message translates to:
  /// **'Notary agreement'**
  String get notaryAgreementText;

  /// No description provided for @govtLetterForVehicleSeizeText.
  ///
  /// In en, this message translates to:
  /// **'Govt letter for vehicle seize'**
  String get govtLetterForVehicleSeizeText;

  /// No description provided for @remove_err_receipt_error_msg.
  ///
  /// In en, this message translates to:
  /// **'Receipt marked as error. Please remove the error marked against the receipt to print'**
  String get remove_err_receipt_error_msg;

  /// No description provided for @mostRecentReceipt.
  ///
  /// In en, this message translates to:
  /// **'Most recent receipt'**
  String get mostRecentReceipt;

  /// No description provided for @rejectedCashReceipts.
  ///
  /// In en, this message translates to:
  /// **'Rejected cash receipts'**
  String get rejectedCashReceipts;

  /// No description provided for @medicalReportText.
  ///
  /// In en, this message translates to:
  /// **'Medical report'**
  String get medicalReportText;

  /// No description provided for @removeReportedErrButtonPrefix.
  ///
  /// In en, this message translates to:
  /// **'Remove reported error on'**
  String get removeReportedErrButtonPrefix;

  /// No description provided for @recordMOMAllLinkedLoanAccountTitleFE.
  ///
  /// In en, this message translates to:
  /// **'Do you want to record MOM details for all the linked loans allocated to you ?'**
  String get recordMOMAllLinkedLoanAccountTitleFE;

  /// No description provided for @recordMOMAllLinkedLoanAccountSubTitleFE.
  ///
  /// In en, this message translates to:
  /// **'Total Number of HPA allocated to you'**
  String get recordMOMAllLinkedLoanAccountSubTitleFE;

  /// No description provided for @recordMOMAllLinkedLoanAccountTitleSuperVisor.
  ///
  /// In en, this message translates to:
  /// **'Do you want to record MOM details for all the linked loans allocated to you/reportees?'**
  String get recordMOMAllLinkedLoanAccountTitleSuperVisor;

  /// No description provided for @recordMOMAllLinkedLoanAccountSubTitleSuperVisor.
  ///
  /// In en, this message translates to:
  /// **'Total Number of HPA allocated to you/reportees'**
  String get recordMOMAllLinkedLoanAccountSubTitleSuperVisor;

  /// No description provided for @skipText.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipText;

  /// No description provided for @consentLetter.
  ///
  /// In en, this message translates to:
  /// **'Consent letter for settlement'**
  String get consentLetter;

  /// No description provided for @youCanUploadMaxSingleImagesText.
  ///
  /// In en, this message translates to:
  /// **'You can upload max 1 image'**
  String get youCanUploadMaxSingleImagesText;

  /// No description provided for @rectify.
  ///
  /// In en, this message translates to:
  /// **'Rectify'**
  String get rectify;

  /// No description provided for @updateAckSlip.
  ///
  /// In en, this message translates to:
  /// **'Update Acknowledgment slip'**
  String get updateAckSlip;

  /// No description provided for @currentReceipts.
  ///
  /// In en, this message translates to:
  /// **'Current receipts'**
  String get currentReceipts;

  /// No description provided for @unatchedReceipts.
  ///
  /// In en, this message translates to:
  /// **'Unbatched receipts'**
  String get unatchedReceipts;

  /// No description provided for @rejectedReceiptsTitlePrefix.
  ///
  /// In en, this message translates to:
  /// **'Rejected PIS#'**
  String get rejectedReceiptsTitlePrefix;

  /// No description provided for @insuranceClaimFormImage.
  ///
  /// In en, this message translates to:
  /// **'Insurance Claim Form Image'**
  String get insuranceClaimFormImage;

  /// No description provided for @rectifyLinkText.
  ///
  /// In en, this message translates to:
  /// **'Rectify now'**
  String get rectifyLinkText;

  /// No description provided for @multiplePisExist.
  ///
  /// In en, this message translates to:
  /// **'Multiple rejected PIS exists:'**
  String get multiplePisExist;

  /// No description provided for @pisAlreadyRectifiedText.
  ///
  /// In en, this message translates to:
  /// **'PIS already rectified'**
  String get pisAlreadyRectifiedText;

  /// No description provided for @consumedLimitAPIFailureText.
  ///
  /// In en, this message translates to:
  /// **'Cash limit check failed. Please try again after some time'**
  String get consumedLimitAPIFailureText;

  /// No description provided for @cashPaymentModeNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Cash Payment mode not allowed for this case.'**
  String get cashPaymentModeNotAllowed;

  /// No description provided for @attachImage.
  ///
  /// In en, this message translates to:
  /// **'Attach Image'**
  String get attachImage;

  /// No description provided for @captureAdditionalCollateralImagesText.
  ///
  /// In en, this message translates to:
  /// **'Capture Additional Collateral images'**
  String get captureAdditionalCollateralImagesText;
  /// No description provided for @captureAdditionalDeathCertificateImagesText.
  ///
  /// In en, this message translates to:
  /// **'Capture Additional Death Certificate images'**
  String get captureAdditionalDeathCertificateImagesText;

  /// No description provided for @collateralTooltipText.
  ///
  /// In en, this message translates to:
  /// **'Capture Collateral for all 4 sides \n(Front, back and both sides)'**
  String get collateralTooltipText;

  /// No description provided for @collateralImageText.
  ///
  /// In en, this message translates to:
  /// **'Collateral Image'**
  String get collateralImageText;

  /// No description provided for @collateralWithText.
  ///
  /// In en, this message translates to:
  /// **'Collateral is with'**
  String get collateralWithText;

  /// No description provided for @addImage.
  ///
  /// In en, this message translates to:
  /// **'Add Image'**
  String get addImage;
  /// No description provided for @uploadSurrenderLetter.
  ///
  /// In en, this message translates to:
  /// **'Upload Surrender Letter'**
  String get uploadSurrenderLetter;
}

class _DispositionAndDepositionLocalizationsDelegate
    extends LocalizationsDelegate<DispositionAndDepositionLocalizations> {
  const _DispositionAndDepositionLocalizationsDelegate();

  @override
  Future<DispositionAndDepositionLocalizations> load(Locale locale) {
    return SynchronousFuture<DispositionAndDepositionLocalizations>(
        lookupDispositionAndDepositionLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_DispositionAndDepositionLocalizationsDelegate old) =>
      false;
}

DispositionAndDepositionLocalizations
    lookupDispositionAndDepositionLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return DispositionAndDepositionLocalizationsEn();
  }

  throw FlutterError(
      'DispositionAndDepositionLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
