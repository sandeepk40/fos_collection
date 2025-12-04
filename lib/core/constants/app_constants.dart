import "package:flutter/material.dart";

int databaseSchemaVersion = 7;
int kNextEightDays = 8;
int kStartTime = 8;
int kEndTime = 19;
int kNextOneMonth = 30;
double kValueOne = 1;
int kAddCommentsMaxLength = 500;
int kPTPAddCommentsMaxLength = 4000;
int kAddClaimsTextFieldMaxLength = 200;
int kMaxFileLength = 4;
int kSingleImageLength = 1;
int kPleaseMentionedMaxLength = 50;
int kAddCommentsMinLength = 5;
int kAddMentionTextMinLength = 1;
int kMaxLines1 = 1;
int kMaxLength15 = 15;
int kPincodeLength = 6;
int kAddressCount = 6;
int kContactsCount = 6;
int kMaxLength16 = 16;
int kMaxLength25 = 25;
int kMaxLength255 = 255;
int kIfscCodeLength11 = 11;
String kSearchRegXText = "[0-9a-zA-Z]";
String kNoHpaFound = "COL10019";
int kPageSize = 10;
String kObscuringCharacterX = "X";
int kNotificationThresholdPeriod = 7;
int kNotificationThresholdPeriodOffline = 0;
int kMaxDaysToShowResendReceipt = 90;
int kFontBold = 2;
int kFontNormal = 1;
int kFontSize1 = 1;
int kFontSize2 = 2;
int kFontSize5 = 5;
int kFontAlignLeft = 0;
int kFontAlignCenter = 1;
int kMaxTransactionsToShowPrintReceipt = 3;
int kMaxTransactionsToShowViewReceipt = 2;
int kPeriod = 20;
int kMaximumThresHold = 10;
int kMinimumThresHold = 3;
int kSearchTextLength1 = 1;
int kSearchTextLength2 = 2;
int kSearchTextLength3 = 3;
const int kOutboundSynPeriodInSecond = 300;
int kWarningLowBatteryLevel = 20;
int kDangerLowBatteryLevel = 10;
int kOTPExpiryDuration = 0; // in seconds,configurable
int kOTPResendOptionTime = 30; // in seconds, configurable
int kOTPResendMaxLimit = 3;
int kDataRefreshTimerInterval = 10;
String kDashCharacter = "-";
String kWhiteSpaceRegex = r"^\s*$";
String kFocucCustomerWithSpace = "Focus Customer";

String kViewMap = "View Map";
String kFILocationHistory = "FI Address";
String kRemoveCancelledReceipts = "Remove Cancelled Receipts";
String kCancelReceipt = "Cancel Receipt";

String kFILocationLabelAndCount = "Last location";
int kMaxAutoFinChequeNumberLength = 10;
int kMaxFinoneChequeNumberLength = 6;

String kAutoFinInvalidChequeNumberText =
    "Cheque Number should be less than 10 digits";
String kFinoneInvalidChequeNumberText =
    "Cheque Number should be exact 6 digits";

List<String> kShowPrintReceiptModes = ["cash", "dd", "cheque"];
String kRequiredFieldMsg = "This field is required.";
String kAccountDetailsDocFolder = "AccountDetailsDocs";
//Create Singleton class to hold app level data
String? loggedInUserEmail = "";
bool? isOfflineMode = false;

final GlobalKey<NavigatorState> homeNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: "homeNavigatorKey");
final GlobalKey<NavigatorState> dispositionNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: "dispositionNavigatorKey");
final GlobalKey<NavigatorState> paymentNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: "paymentNavigatorKey");
final GlobalKey<NavigatorState> depositionNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: "depositionNavigatorKey");
final GlobalKey<NavigatorState> moreNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: "moreNavigatorKey");
final GlobalKey<NavigatorState> collectionGlobalNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: "collectionGlobalNavigatorKey");
final GlobalKey bottomSheetScaffoldKey = GlobalKey();

enum NavigationFrom {
  paymentBottomTab,
  ptpMomBottomTab,
  smePtpMomBottomTab,
}

class LocalStorageKey {
  static const String lastAllocAccSyncDate = "fe_lastAllocAccSyncDate";
  static const String inProgressAllocAccSyncDate =
      "fe_inProgressAllocAccSyncDate";
  static const String inProgressAllocAccCurrentPageNumber =
      "fe_inProgressAllocAccCurrentPageNumber";
}

class ApiParamsConstants {
  static const String finnOne = "FINNONE";
  static const String autoFin = "AUTOFIN";
  static const String address = "address";
  static const String contact = "contact";
}

class ApiPageConstants {
  static const String recordPtpPage = "Record PTP";
  static const String collectPaymentPage = "Collect Payment";
  static const String accountDetailPage = "Account Detail";
  static const String visitToBase = "Visit To Base";
}

class FileConstants {
  static const String recordPtpImagePath = "fos_collection/record_ptp/images";
}

class AllocatedAccountsBlocConstants {
  static const String started = "STARTED";
  static const String completed = "COMPLETED";
}

class DateFormater {
  static const String ddMMyyyy = "dd/MM/yyyy";
  static const String dMMyyyy = "d/MM/yyyy";
  static const String yyyyMMdd = "yyyy-MM-dd";
  static const String ddMMMyyyy = "dd MMM yyyy";
  static const String ddMMMyy = "dd MMM yy";
  static const String mmm = "MMM";
  static const String dd = "dd";
  static const String mmmyyyy = "MMM yyyy";
  static const String yyyyMMddTHHmmss = "yyyy-MM-dd'T'HH:mm:ss";
  static const String yyyyMMddHHmmss = "yyyy-MM-dd HH:mm:ss";
  static const String ddMMMyyyyhhmma = "dd MMM yyyy | hh:mm a";
  static const String ddMMyyyyHHmmss = "dd-MM-yyyy HH:mm:ss";
  static const String ddMMyyyyHHmm = "dd-MM-yyyy HH:mm";
}

class GoogleMapInfo {
  static const String mapKey = "AIzaSyBCzSH4W6a6aznkI7npaje2cgNmJaWj7bQ";
}

enum DepositionNavigatePage {
  rejectedPisPage,
  unBatchedDepositionScreen,
  rectifiedDepositionScreen
}

class ActivityList {
  static const String kActivity = "activity";
  static const String kTimestamp = "timestamp";
  static const String kNextActionDate = "nextActionDate";
}

class ClaimsConstants {
  static const String kBackButton = "backButton";
  static const String kModeOfTravel = "modeOfTravel";
  static const String kPurpose = "purpose";
  static const String kSubPurpose = "subPurpose";
  static const String kVisitPurpose = "visitPurpose";
  static const String kCustomer = "Customer";
  static const String kAlphaNumericRegex = "[0-9a-zA-Z ]";
  static const String kAlphaRegex = "[a-zA-Z ]";
  static const String k7Purpose = "7";
  static const String k21SubPurpose = "21";
  static const String k2Wheeler = "2 wheeler";
  static const String kReturnToOffice = "Return to office";
  static const String kReturnToBase = "Return to base";
}
