// Common
import "../../features/common/master_config.dart";

const String kLacs = "lacs";

//Account Details constants
//customer_details entity
const String kCall = "Call";
const String kWhatsapp = "WhatsApp";
const String kSms = "SMS";
const String kLocation = "Location";
const String kViewStatCard = "View Stat\nCard";
const String kRecordPtp = "Record\nPTP/MOM";
const String kCollectPayment = "Collect payment";
const String kPaymentLink = "Payment\nlink";
const String kBorrowerTitle = "Basic Profile";
const String kCoBorrowerTitle = "Co-Borrower";
const String kGuarantorTitle = "Guarantor";
//account_details_entity
const String kBorrowerLabel = "Borrower/Co-Borrower/Guarantor";
const String kLoanDetailsLabel = "Loan Details";
const String kVehicleDetailsLabel = "Vehicle/Collateral Details";
const String kLinkedLoanDetailsLabel = "Linked Loan Details";
const String kLegalHistoryLabel = "Legal History";
const String kLoanRecallLabel = "Loan recall Notice";
const String kDemandLabel = "Demand Notice";
const String kArbiLabel = "Arbitration Notice";
const String kPaymentHistoryLabel = "Payment History";
const String kLocationHistoryLabel = "Location History";
const String kFILocationHistoryLabel = " FI Location History";
const String kVehicleLocationHistoryLabel = "  Vehicle Location History";
const String kBureauHistoryLabel = "Bureau History";
//TODO: Remove this string from bloc and repository_impl
const String kFailedText = "Something went wrong !...";
const String kStar = " *";
const String kTime = "Time";
const String kChooseAddress = "Choose Address";
const String kCallNotConnectedText = "Call not connected";
//loan_details_entity
const String kHpa = "HPA";
const String kBusiness = "FOS - Onboarding";
const String kCollection = "FOS - Collections";
const String kLineOfBusiness = "Line of business";
const String kContractType = "Contract type";
const String kLoanDate = "Loan date";
const String kLoanAmount = "Loan amount";
const String kNoOfInstallments = "No of installments";
const String kFrequency = "Frequency";
const String kNextInstallmentAmount = "Next installment amount";
const String kNextInstallmentDate = "Next installment date";
const String kFutureSOH = "Future SOH";
const String kAUM = "AUM";
const String kContractStatus = "Contract status";
const String kOpeningDPD = "Opening DPD (Ageing)";
const String kCurrentDPD = "Current DPD (Ageing)";
const String kPeakAgeing = "Peak ageing";
const String kAmountCollectedTillDate = "Amount collected till date";
const String kNoOfInstallmentsPaid = "No of installments paid";
const String kTotalOverdue = "Total overdue amount";
const String kPaymentMode = "Payment Mode";
const String kAIC = "AIC";
const String kPenalCharges = "Penal Charges";
const String kSmePenalCharges = "Penal charges";
const String kVehicleReleaseCharges = "Vehicle release charges";
const String kRepossessionCharges = "Repossession charges";
const String kNPACategory = "NPA category";
const String kDisposalLossDate = "Disposal loss date";
const String kDeliquencyString = "Deliquency string\n(last 6 months)";
const String kCollectionPropensity = "Collection propensity";
const String kRepaymentScheduleView = "Repayment schedule";
const String kView = "View";
const String kRegister = "Register";
const String kContinue = "Continue";
const String kSwap = "Swap";
const String kRectify = "Rectify";
const String kVehicleRcUpdate = "Update";
//bureau_history_entity.dart
const String kOffUsLastPaymentDate = "Off-us last payment date";
const String kOffUsPaymentAmount = "Off-us payment amount";
const String kOffUsDefaultDate = "Off-us default date";
const String kOffUsDefaultDPD = "Off-us default DPD";
const String kProductType = "Product type";
const String kWrittenOff = "Written off";
const String kSuitFiledAndWilfulDefaulter = "Suit field & wilful defaulter";
const String kBureauAddress = "Bureau address";
const String kViewAll = "View All";
const String kBureauContactDetails = "Bureau contact details";
//account_details_entity.dart
const String kBusinessLine = "Business\nline";
const String kNoOfAccounts = "Number of\naccounts";
const String kNpcBdDlCaseCount = "NPC/BD/DL case count";
const String kAmountOverdue = "Amount overdue";
const String kDueDate = "Due Date";
const String kDueDay = "Due day";
const String kInstallmentAmount = "Installment amount";
const String kInstallmentNo = "Installment No";
const String kInstallmentDate = "Installment Date";
const String kInstallmentType = "Instalment Type";
const String kAmountFinanced = "Amount Financed";
const String kTenure = "Tenure (months)";
const String kRate = "Rate (%)";
const String kTotal = "Total";
const String kRCNoSerialNo = "RC no./Serial no.";
const String kMakeAndModel = "Make and model";
const String kRCUpdated = "RC updated";
const String kColorOfVehicle = "Colour of vehicle";
const String kManufacturingYear = "Manufacturing year";
const String kYes = "Yes";
const String kNo = "No";
const String kClusterId = "CIF/Cluster ID";
const String kName = "Name";
const String kFatherName = "Father’s name";
const String kPermanentAddress = "Permanent address";
const String kPermanent = "PERMANENT";
const String kCurrentAddress = "Current address";
const String kOfficeAddress = "Office address";
const String kMobileNumber = "Mobile number";
const String kAltMobileNumber = "Alternate mobile number";
const String kUnverifiedContctNumbers = "Unverified contact numbers";
const String kAlternateContact = "Alternate contact";
const String kCustomerSegmentation = "Customer segmentation";
const String kCustomerSegmentationSubtype = "Customer segmentation sub-type";
const String kEntityName = "Entity Name";
const String kConstitution = "Constitution";
const String kRegisteredAddress = "Registered address";
const String kPlaceOfBusinessAddress = "Place of business address";
const String kOfficePhoneNumber = "Office phone number";
const String kRepresentativeName = "Representative Name";
const String kRepresentativeDesignation = "Representative designation";
const String kRepresentativeMobileNo = "Representative mobile no.";
const String kRepresentativeEmailId = "Representative email-ID";
const String kLocationPermissionPermanentlyDenied =
    "Location permissions are permanently denied, we cannot request permissions.";
const String filterAndSort = "Filter & Sort";
const String apply = "Apply";
const String clearAll = "Clear all";
const String kSubmit = "Submit";
const String kVisit = "Visit";

//User Restriction Message
const String kUserNotInFinnone =
    "Onboarding issue detected - user not onboarded in Finn-One. Please contact the IGA team for assistance";
const String kUserNotInLms =
    "Onboarding issue detected - user not onboarded in LMS++. Please contact the IGA team for assistance";
const String kUserNotInLmsFinnone =
    "Onboarding issue detected - user not onboarded in Finn-one and LMS++. Please contact the IGA team for assistance";
// Action for launcher
const String kPhoneCallAction = "tel://";
// common_utils
const String kPromiseToPay = "Promise to Pay";
const String kPromiseToPayBranch = "Promise to Pay - Walk-in to branch";
const String kFollowUp = "Follow up";
const String kCanNotPay = "Cannot pay";
const String kCustomerReadyToSettle = "Customer ready to settle";
const String kWillNotPay = "Will not pay";
const String kCustomerNonContactble = "Customer Non Contactable";
const String kSendPaymentLink = "Send payment link";
const String kPaymentDoneByCustomer = "Payment done by customer";
const String kCallText = "C";
const String kVisitText = "V";
const String kCustomer = "Customer";
const String kAmount = "Amount";
const String kPtpDate = "PTP Date";
const String kFollowUpDate = "Follow Up Date";
const String kAddComments = "Add comments";
const String kConsentLetter = "Consent letter";
const String kHaveYouSeenVehicle = "Have you Seen Vehicle";
const String kHaveYouSeenCollateral = "Have you Seen Collateral";
const String kVehicleWith = "Vehicle With";
const String kVehicleImage = "Vehicle Image";
const String kProofOfVisitType = "Proof of visit type";
const String kConatctNumber = "Contact Number";
const String kNoContact = "No contact";
const String kRequestSuperVisorVisit = "Request for supervisor visit";
const String kImageProof = "Image proof";
const String kInsuranceImage = "Insurance Image";
const String kFirImage = "FIR Image";
const String kFIRDocument = "FIR";
const String kPersonContacted = "Person contacted";
const String kDisposition = "Disposition";
const String kSubDisposition = "Sub-disposition";
const String kDeathCertificateText = "Death Certificate";
const String kPleaseMention = "Please mention";
const String kVehicleInsurance = "Vehicle Insurance";
const String kInsuranceClaimImage = "Insurance Claim Image";
const String kCustomerNotAvailableAddress =
    "Customer is not available at address";
const String kCustomerOutOFStation = "Customer is out of station";
const String kCustomerNotTrackableAndVehicleTraceable =
    "Customer not trackable and vehicle traceable";
const String kCustomerNotTraceableAndVehicleTraceable =
    "Customer not traceable and vehicle traceable";
const String kCustomerWantsToSettle = "Customer wants to settle";
const String kDoorLocked = "Door locked";
const String kAmountCanNotEmpty = "PTP amt. cannot be empty.";
const String kOther = "Other";
const String kInsuranceClaimPending = "Insurance claim pending";
const String kSeenInsuranceClaimForm = "Have you seen insurance claim form?";
const String kCanNotPayVehicleTheftStolen = "Vehicle theft/stolen";
const String kWillNotPayVehicleTheftStolen = "Vehicle theft/Stolen";
const String kVehicleSeizedByGovt = "Vehicle seized by government authority";
const String kCustomerInterestedToSurrender =
    "Customer Interested to surrender";
const String kVehicleSeizedAgency = "Vehicle seized by government agency";
const String kCustomerCriticallyIll = "Customer critically ill";
const String kCustomerHasSubleasedTheVehicle =
    "Customer has sub leased the vehicle";
const String kCustomerInJail = "Customer in jail";
const String kHaveYouSeenFIR = "Have you seen the FIR?";
const String kCustomerExpired = "Customer expired";
const String kDeathCertificate = "Capture death certificate";
const String kCustomerShifted = "Customer shifted";
const String kAddressNotFoundText = "Address not found";
const String kCustomerAndVehicleNotTraceable =
    "Customer and Vehicle not traceable";
const String kBFE = "BFE";
const String kVehicleWithKey = "VehicleWith";
const String kProofOfVisitKey = "ProofOfVisit";
// used in record_ptp_bloc
const String kPersonContactedKey = "PersonContacted";
const String kTitle = "title";
const String kDesc = "description";
const String kMomSuccessMsgTitle = "MOM recorded successfully.";
const String kPaymentLinkSuccessMsgTitle =
    "Payment link sent and MOM recorded successfully";
const String kFollowUpSuccessMsgTitle = "Follow up scheduled successfully.";
const String kPtpBranchSuccessMsgTitle =
    "Branch location link sent and PTP recorded successfully.";
const String kPtpSuccessMsgTitle = "PTP recorded successfully.";
const String kDL = "Disposal Loss";
const String kRepossessionAndPoliceIntimation =
    "Repossession: Repossession and police intimation done";
const String kRepossessionPostIntimationToCustomer =
    "Repossession: Post intimation to customer";
const String kRepossessionVehicleDisposed = "Repossession: Vehicle disposed";
const String kSurrenderRepossessionAndPoliceIntimation =
    "Surrender: Repossession and police intimation done";
const String kSurrenderPostIntimationToCustomer =
    "Surrender: Post intimation to customer";
const String kSurrenderVehicleDisposed = "Surrender: Vehicle disposed";
const String kTakeLegalAction = "Take legal action";
const String kStartEarlyRepossession = "Start early repossession";
const String kVehicleAccident = "Vehicle accident";
const String kInsuranceClaimRejected = "Insurance claim rejected";
const String kPTPScheduledFor = "PTP scheduled for";
const String kFollowUpScheduledFor = "Follow up scheduled for";
const String kViewSOA = "View SOA";
const String kProceed = "Proceed";
const String kQuickPay = "Quick pay";
const String kSuperVisorStatusHide = "NO_SR_FLAG";
const String kSuperVisorStatusDisable = "DISABLE_SR_FLAG";
const String kSuperVisorStatusEnable = "ENABLE_SR_FLAG";
const String kCustomerTraceableStatus = "CNC-VIEW";
const String kCustomerNotTraceableStatus = "CNC-NON-TRACEABLE-VIEW";
const String kWrongContactActionCode = "CNC_WRONG_NO";

const String kpaymentHpa = "payment_hpa";
const String kTotalOverdueAmount = "Total overdue amount";
const String kLegalCharges = "Legal charges";
const String kChequeReturnCharges = "Cheque return charges";
const String kCashHandlingCharges = "Cash handling charges";
const String kMobileNo = "Mobile no";
const String kCheque = "Cheque";
const String kAutofin = "AUTOFIN";
const String kFinnone = "FINNONE";
const String kDD = "DD";
const String kCash = "Cash";
const String kMls = "MLS";
const String kDynamicQR = "Dynamic QR";
const String kReceiptLimitExceededMsg =
    "Receipt limit of {1} has been exceeded.\nPlease go online to proceed";
const String kCashLimitExceededMsg =
    "Cash limit of ₹{1} has been exceeded.\nPlease go online to proceed";
const String kLimitExceeded = "Limit Exceeded";
const String kDynamicQRCodeNotAvailableInOffline =
    "Dynamic QR payment option is not available in offline mode. Please come online to use dynamic QR payment option";
const String kTypeOfInsurance = "Type of";
const String kPaymentFailedMessage =
    "Payment failed. MOM not recorded. Please retry.";
//Address Types:
const String kOfficeAddressType = "OFFICE";
const String kPermanentAddressType = "PERMANENT";
const String kCurrentAddressType = "CURRENT";
const String kCorrespondenceAddress = "Correspondence Address";
const String kAlternateAddress1 = "Alternate address 1";
const String kAlternateAddress2 = "Alternate address 2";
const String kAlternateAddress3 = "Alternate address 3";
const String kAlternateAddress4 = "Alternate address 4";

const String kSortByKey = "sortby";
const String kCalendarDate = "calendarDate";
//allocated_accounts_db_datasource.dart
const String kColumnAIC = "aic";
const String kColumnRollBack = "rollBack";
const String kColumnOpenPTP = "openPTP";
const String kColumnBrokenPTP = "brokenPTP";
const String kColumnNewAllocation = "newAllocation";
const String kColumnFollowUp = "followUp";
const String kColumnNBD = "nbd";
const String kColumnFullyPaid = "fullyPaid";
const String kColumnForwardFlow = "forwardFlow";
const String kColumnUnpaidMonth = "unpaidThisMonth";
const String kColumnNormalised = "normalised";
const String kColumnSupervisorVisitNeeded = "supervisorVisitNeeded";
const String kColumnPreApprovedSettlementOffer = "preApprovedSettlementOffer";
const String kColumnApprovedSettlement = "approvedSettlement";
const String kColumnLegalInitiated = "legalInitiated";
const String kColumnNACHActive = "nachActive";
const String kColumnNonStarter = "nonStarter";
const String kColumnMonthOnBook36 = "monthOnBook36";
const String kColumnStabilised = "stabilised";
const String kColumnPartiallyPaid = "partiallyPaid";
const String kColumnLastTwoMonthNoMovement = "lastTwoMonthNoMovement";
const String kColumnFrequency = "frequency";
const String kColumnLastThreeMonthNoMovement = "lastThreeMonthNoMovement";
const String kColumnHPANumber = "hpaNumber";
const String kColumnVehicleRegNumber = "vehicleRegNumber";
const String kColumnRiskRating = "riskRating";
const String kColumnDueDate = "dDate";
const String kColumnPtpDate = "ptpDate";
const String kColumnFollowUpDate = "followupDate";
const String kColumnDueDay = "dDay";
const String kColumnAmount = "amount";
const String kColumnAUM = "aum";
const String kColumnCcReferred = "ccReferred";
const String kColumnBranchCode = "loanAccountBranchCode";
const String kColumnIs3BrokenPTP = "is3BrokenPTP";
const String kColumnSuperVisorReferredStatus = "srVisitReqStat";

const String kRollback = "Rollback";
const String kOpenPTP = "Open PTP";
const String kBrokenPTP = "Broken PTP";
const String kNewAllocations = "New Allocations";
const String kNBD = "NPA by Definition (NBD)";
const String kFullyPaid = "Fully Paid";
const String kForwardFlow = "Forward flow";
const String kIsAgeing1FF = "isAgeing1FF";
const String kIsAgeing2FF = "isAgeing2FF";
const String kIsAgeing3FF = "isAgeing3FF";
const String kIsAgeing412FF = "isAgeing412FF";
const String kIs3BrokenPTP = "is3BrokenPTP";
const String kUnpaidCCcases = "unpaidCC";
const String kRepoStock = "RepoStock";
const String kIsStage3contract = "isStage3contract";
const String kIsLastCurrentMonthUnpaid = "isLastCurrentMonthUnpaid";
const String kUnPaidForThisMonth = "Unpaid for this month";
const String kNormalFlow = "Normal flow";
const String kSuperVisorVisitNeeded = "Supervisor Visit Needed";
const String kPreApprovedSettlementOffer = "Pre-Approved settlement offer";
const String kSettlementApproved = "Settlement approved";
const String kLegalInitiated = "Legal initiated";
const String kNACHActive = "NACH Active";
const String kNonStarter = "Non Starter";
const String k30PlusMonthOnBook = "30+6 Month on Book";
const String kStabilized = "Stabilized";
const String kPartiallyPaid = "Partially Paid";
const String kLast2MonthsNoMovement = "Last 2 months no movement";
const String kFrequencyOfPayments = "Frequency of payments";
const String kLast3MonthsNoMovement = "Last 3 months no movement";
const String kCcReferred = "CC Referred";
const String kKeyFrequencyOfPayments = "frequencyOfPayments";
const String kKeyAgeing = "ageing";
const String kSupervisorReferred = "supervisorreferred";

const String kMonthly = "Monthly";
const String kQuarterly = "Quarterly";
const String kHalfYearly = "Half-yearly";

const String kDueDateAscendingSort = "Duedate";
const String kDueDayAscendingSort = "Dueday";
const String kAgeingHighToLowSort = "Ageing";
const String kTotalOverdueAmountHighToLowSort = "TotalOverdueAmt";
const String kAUMDescendingSort = "AUM";

const String kMapKeyCollectionStatus = "CollectionStatus";
const String kMapKeyAgeing = "Ageing";
const String kMapKeyRollRate = "Rollrate";
const String kMapKeyActions = "Actions";
const String kMapKeyFilterByFE = "Filter By FE";
const String kMapKeyFilterByFEAPI = "filterByFE";
const String kSelectAll = "Select All";
const String kMyContracts = "My Contracts";
const String kMapKeyFrequencyOfPayments = "frequencyOfPayments";
const String kMapKeySortBy = "sortBy";
const String kMapKeySupervisorReferred = "supervisorReferred";
const String kMapKeyRiskRating = "RiskRating";
const String kPrimaryNumber = "PRIMARYMOBILENO";
const String kAlternateNumber = "ALTERNATEMOBILENO";

//Filters
const String monthOnBook36Text = "30+6 Month on Book";
const String kNewMonthOnBook36Text = "30plus6MonthOnBook";
const String noInternetConnection = "No Internet Connection";
const String kPtpFailure = "PTP Failure.";
const String kPtpSubmitFailureMessage =
    "Disposition could not be registered successfully. Please retry after some time or contact helpdesk.";
const String kRaiseTicketSubmitFailureMessage =
    "Raise ticket could not be registered successfully. Please retry after some time or contact helpdesk.";
const String kRaiseTicketSubmitSuccessMessage =
    "Your ticket has been raised successfully";
const String kPtpRecordedSuccessfully = "PTP recorded successfully.";
const String kConfigCollectionsDataStorageFailure =
    "Config CollectionsData Storage Failure";
const String kDispositionStorageFailure = "Disposition Storage Failure";
const String kRupees = "₹";
const String kAccountNumberDoesNotMatched = "Account number does not match";
const String kAccountNumberCannotMoreThan16Digit =
    "Account number cannot be more than 16 digits";
const String kAccountNumberCannotMoreThan25Digit =
    "Account number cannot be more than 25 digits";
const String kConfirmAccountNumberCannotMoreThan25Digit =
    "Confirm Account number cannot be more than 25 digits";
const String kIfscCodeNotValid = "IFSC code Not Valid";

const String error = "error";
const String noContactDetailFound = "No contact details found for this account";
const String kSOA = "SOA";
const String kCurrentNACHMandateStatus = "Current NACH Mandate Status";
const String kLastReceiptIssuedMobileNo = "Last Receipt Issued Mobile No.";
const String kMaskingString = "XXXXXX";
const String kFail = "failure";
const String kActive = "Active";
const String kInActive = "Inactive";
const String kDeclined = "Declined";
const String noAgentDetailFound =
    "Agent mobile number is not found. Please check.";
const String kCallPlaced = "Call successfully placed";
//Deposition constants
const String kAll = "All";
const String kCreated = "Created";
const String kRejected = "Rejected";
const String kPending = "Pending";
const String kCompleted = "Completed";
const String kBank = "Bank";
const String kSuccess = "success";
const String kPendingRequest = "Pending request";
const String kPaymentReciptGeneratedTitle =
    "Payment receipt generated and MOM recorded successfully";
const String kIssueType1 = "Technical issues";
const String kIssueType2 = "Collections issues";

const String kLoginIssue = "Login and Authentication Problems";
const String kCrashIssue = "App Crashes and Freezes";
const String kDeRegisterIssue = "Device deregisteration required";
const String kOtherIssue = "Other issue, specify";

const String kReceiptIssue =
    "Payment done but receipt message or link not received to customer";
const String kQRIssue = "QR code not generated";
const String kSOAIssue = "Payment received but not reflecting in SOA";
const String kPaymentNotTriggered = "Payment link not triggered to customer";
const String kEmptyString = "";
const String kAcceptedFormats = "Acceptable file formats:";
const String kPdfFormats = ".pdf";
const String kJPGFormats = ".jpg, .jpeg";
const String kPNGFormats = ".png";
const String kTiffFormats = ".tiff";

const String kPDF = "PDF";
const String kTIFF = "TIFF";

const String kUnsupportedFormat =
    "Unsupported Format,$kAcceptedFormats$kPdfFormats, $kJPGFormats, $kPdfFormats, $kTiffFormats";
const String kVideoMime = "video/mp4";
const String kTextMime = "text/plain";
const String kImageMime = "image/jpeg";
const String kPNGMime = "image/png";
const String kTIFFMime = "image/tiff";
const String kPDFMime = "application/pdf";
const String kTicketId = "Ticket ID:";

const String kMMFSLBranch = "$kMMFSL Branch";
const String kMMFSL = "MMFSL";
const String kOutboundSynchronizationInProgressMsg =
    "Outbound synchronization is in progress...";
const String kAlphaRegXText = "[a-zA-Z ]";
const String kAlphaNumericRegXText = "[0-9a-zA-Z]";
const String kAlphaNumericSpaceRegXText = "[0-9a-zA-Z, ]";
const String kTotalOverDueAmountErrorMessage =
    "Total received amount cannot be lesser than total transaction amount";
const String kTravelDebt = "Travel debt";
const String kTravelDebit = "Travel debit";

const String kCashLowerCase = "cash";
const String kChequeLowerCase = "cheque";
const String kDDLowerCase = "dd";
const String kDymamicQRLowerCase = "dynamic qr";

const String kfinOneCashLowerCase = "FIN - CASH";
const String kfinOneChequeLowerCase = "FIN - CHEQUE";
const String kfinOneDDLowerCase = "FIN - DD";
const String kfinOneDynamicQRLowerCase = "FIN - Dynamic QR";

const String kAutofinCashLowerCase = "AUTO - CASH";
const String kAutofinChequeLowerCase = "AUTO - CHEQUE";
const String kAutofinDDLowerCase = "AUTO - DD";
const String kAutofinDynamicQRLowerCase = "AUTO - Dynamic QR";

const String kCashDisposalLossLowerCase = "cash - dl";
const String kChequeDisposalLossLowerCase = "cheque - dl";
const String kDDDisposalLossLowerCase = "dd - dl";
const String kDynamicQRDisposalLossLowerCase = "dynamic qr - dl";

const String kBadDebt = "Bad Debt";
const String kDueAmountZero = "No due for this charge";

const String kfinOneDueCash = "FIN - DUE - CASH";
const String kfinOneDueCheque = "FIN - DUE - CHEQUE";
const String kfinOneDueDD = "FIN - DUE - DD";
const String kfinOneDueDynamicQR = "FIN - DUE - Dynamic QR";

const String kfinOneNonDueCash = "FIN - NONDUE - CASH";
const String kfinOneNonDueCheque = "FIN - NONDUE - CHEQUE";
const String kfinOneNonDueDD = "FIN - NONDUE - DD";
const String kfinOneNonDueDynamicQR = "FIN - NONDUE - Dynamic QR";

const String kEmployeeResignedMessage =
    "Cash, Cheque, and DD payment modes are disabled for your profile. Please use Dynamic QR or Payment Link options.";

String kTravelDebtErrorMessage() {
  return "Travel debit limit of ₹${MasterConfig.dataConfig.kTravelDebtExceedLimit} has exceeded";
}

String kTravelDebitErrorMessage() {
  return "Travel debit limit of ₹${MasterConfig.dataConfig.kTravelDebitExceed200Limit} has exceeded";
}

String kCashDueDayErrorMessage(int cashDueDayMaxLimit) {
  return "Since Cash was not deposited within $cashDueDayMaxLimit days, the Cash/Cheque/DD payment is blocked.";
}

String kExcessDueErrorMessage(
    {required String transactionType, required int amount}) {
  return "$transactionType should not exceed the amount due ₹$amount";
}

String kChequeDdDueDayErrorMessage(int chequeDdDueDayMaxLimit) {
  return 'Since Cheques/DDs were not deposited within $chequeDdDueDayMaxLimit days, the "Cash/Cheque/DD" payment is blocked.';
}

String kDailyCashLimitCollectPaymentErrorMessage() {
  return "Cash limit of ₹. ${MasterConfig.dataConfig.kDailyCashCollectionLimit} has exceeded";
}

const String kDueDayErrorMessage =
    'Since Cash/Cheque/DD was not deposited within prescribed timeline, the "Cash/Cheque/DD" payment is blocked.';

const String kAllocatedAccountsNotificationType = "allocationuser";
const String kCCReferredNotificationType = "ccreferred";
const String kReceiptWithErrorNotificationType = "RECEIPT_WITH_ERROR";
const String kHelpdeskNotificationType = "HELPDESK";
const String kReceiptWithErrorAbmAcmNotificationType =
    "RECEIPT_WITH_ERROR_FOR_ABM_AND_ACM";
const String kRejectedPisForAbmAcmNotificationType =
    "REJECTED_PIS_FOR_ABM_AND_ACM";
const String kDispositionLinkedLoanNotificationType =
    "DISPOSITION_LINKED_LOANS";
const String kDatamartLinkedLoanNotificationType = "DATAMART_LINKED_LOANS";
const String kPaymentLinkedLoanNotificationType = "PAYMENT_LINKED_LOANS";
const String kAccountLinkedLoanNotificationType = "ACCOUNT_LINKED_LOANS";
const String kSupervisorVisitAbmAcmNotificationType = "SUPERVISOR_VISIT";
const String kNACHNotificationType = "NACH_NOTIFICATIONS";
const String kFocuCustomerNotificationType = "focus_customer_notifications";
const String kFESRVisitNotificationType = "FE_SR_VISIT";
const String kABMACMSRVisitNotificationType = "ABM_ACM_SR_VISIT";
const String kRejectedPisNotificationType = "REJECTED_PIS";
const String kFESelfNotificationSubType = "FE Revisit";
const String kSupervisorSelfNotificationSubType = "Supervisor self visit";
const String kSupervisorJointNotificationSubType = "Supervisor joint visit";
const String kSupervisorReviewCompletedNotificationSubType =
    "Supervisor review completed";
const String kAutoClosedReceivedPaymentNotificationSubType =
    "Auto Closed – Received Payment";
const String kSuperVisorVisitNotificationType = "SR_VISIT_COMPLETE";
const String kAllocatedAccountsScreen = "Allocated Accounts Screen";
const String kNPA = "NPA";
const String kPNPA = "PNPA";
const String kRepossession = "REPOSSESSION";
const String kLegal = "LEGAL";
const String kNonNPA = "NON-NPA";
const String kContactAdded = "CONTACT_ADDED";
const String kAddressAdded = "ADDRESS_ADDED";
const String kContactUpdated = "CONTACT_UPDATED";
const String kAddressUpdated = "ADDRESS_UPDATED";
const String kTimeFormat24Hours = "HH:mm";
const String kDateTimeFormat24HourMonthInName = "dd MMM, HH:mm";
const String kUserDataStorageFailure = "UserDataStorageFailure";
const String kResendReceiptSuccessMsg = "Receipt sent successfully.";
const String kResendReceiptSuccess = "Resend Receipt";
const String kResendReceiptFailed = "Resend Receipt Failure";

const String kState = "STATE ";
const String kContractNo = "CONTRACT # ";
const String kDate = "DATE ";
const String kReceptNo = "RCPT #";
const String kRcptAmt = "RCPT AMT";
const String kDenoTotal = "DENO TOT";
const String kTotalRcptAmt = "TOTAL RCPT AMT";
const String kInstNo = "INST NO";
const String kInstDate = "INST DT";
const String kIfscCode = "IFSC CODE";
const String kCashActionCode = "COLLPAY_CASH";
const String kChequeActionCode = "COLLPAY_CHEQUE";
const String kDdActionCode = "COLLPAY_DD";

const String kInstallment = "INSTALLMENT";
const String kTxtTotal = "TXN TOT";
const String kRefundAmt = "REFUND AMT";
const String kPymtType = "PYMT TYP";
const String kCustName = "CUST NAME";
const String kMobile = "MOBILE";
const String kCustAddr = "CUST ADDR";
const String kEmpName = "EMP NAME";
const String kCustState = "CUST STATE";
const String kOutStand = "OUTSTAND";
const String kAsOnDate = "As on Date ";
const String kContNo = "CONT #";

const String kPlaceOfBusiness = "PRINCIPAL PLACE FOR BUSI:";
const String kDeclaration =
    "Receipt is subject to actual realisation of payment and in case of litigated contact without prejudice.";
const String kGSTINNo = "GSTIN NO: ";
const String kMahindraFINANCE = "Mahindra FINANCE";
const String kBRANCH = "BRANCH";
const String kTransactionDetails = "TRANSACTION DETAILS";
const String kCustExecutiveSign = "Customer Sign              Executive Sign";
const String kSubHead =
    "First Floor,Sri Das Foundation Building S 20/51 -5 & Sb 20/52-4 , CANTT, MALL RTT MALL ROAD, Above Ubi Bank, VARANASI M ";
const String kDuplicateAccount = " DUPLICATE - ACCOUNT";
const String kReceiptRegular = "RECEIPT (Regular)";
const String kSetting = "Setting";
const String kCallStarted = "STARTED";
const String kCallNotConnected = "Not Connected";
const String kCallCompleted = "COMPLETED";
const String kLastVisitAddressTitle = "Last visit address";
const String kLastReceiptGeneratedAddressTitle =
    "Last receipt generation address";
const String kViewOnMap = "View on map";
const String kNoNavigationAppTitle = "Navigation App not found";
const String kNoNavigationAppMessage =
    "Please install any navigation application to proceed further.";
const String kAndroidGoogleMapsUrl =
    "https://www.google.com/maps/search/?api=1&query=";
const String kGoogleMapsPlayStoreUrl =
    "https://play.google.com/store/apps/details?id=com.google.android.apps.maps";
const String kAppleMapsUrl = "https://maps.apple.com/?q=";
const String kAppleGooleMapsUrl =
    "comgooglemaps://?saddr=&directionsmode=driving&daddr=";
const String kAppleGoolgeMapsAppStoreUrl =
    "https://apps.apple.com/us/app/google-maps/id585027354";
const String kMahindraNumber = "(27366843287473847)";
const String kEvolutePrefix = "ES";
const String kVisiontekPrefix = "97";
const String kFilterAll = "All";
const String kLegalFilesContainerKey = "legal_files";
const String kDashBoardStorageFailure = "DashBoardDataStorageFailure";
const String kDocumentNotAvailableMsg = "Documents are not available";

const String kColumnFirstName = "firstName";
const String kColumnMiddleName = "middleName";
const String kColumnLastName = "lastName";

const String kSettlementRequest = "isSettlementRequest";
const String kVisitRequests = "isVisitRequest";
const String kRepoSuggested = "isRepoSuggested";
const String kLegalSuggested = "isLegalSuggested";
const String kFocusCustomer = "focusCustomer";

const String kSettlementRequestValue = "Settlement Request";
const String kVisitRequestsValue = "Supervisor Visit Needed";
const String kRepoSuggestedValue = "Repo Suggested";
const String kLegalSuggestedValue = "Legal Suggested";
const String kSuccessText = "Success";

//Deposition: ReasonType pis
const String kShortAmountSubmitted = "SHORT_AMOUNT_SUBMITTED";
const String kExcessAmountSubmitted = "EXCESS_AMOUNT_SUBMITTED";
const String kUnclearAck = "UNCLEAR_ACKNOWLEDGEMENT";

const String kInterceptorError = "interceptor error";
const String kStatusCode408 = "408";
const String kHDR = "HDR";
const String kMahindraFinanceWebsiteInformation =
    "*** Kindly login to www.mahindrafinance.com for detailed Bill of Supply/Tax Invoice";

const String kMyTeamsDetailsScaffold = "k_my_teams_details_scaffold";
const String kActivitiesListScaffold = "k_activities_list_scaffold";
const String kInfoKeyGesture = "info_key_gesture";
const String kSettlementPreclosureAmount = "Settlement Preclosure Amount";
const String kUnableToFetchPDF = "Unable to fetch the PDF";

const String kAssignedTask = "Assigned Task";
const String kOfflineErrMsg = "This feature requires internet connectivity";
const String kAssignTask = "ASSIGNED_TASK";

const String pdd = "PDD";
const String listOfActivities = "My List of Activities";
