import "package:flutter/material.dart";

int databaseSchemaVersion = 7;
int kNextEightDays = 8;
int kStartTime = 8;
int kEndTime = 19;
int kNextOneMonth = 30;
double kValueOne = 1;
int kAddCommentsMaxLength = 500;
int kMaxFileLength = 4;
int kPleaseMentionedMaxLength = 50;
int kAddCommentsMinLength = 5;
int kAddMentionTextMinLength = 1;
int kMaxLines1 = 1;
int kMaxLength15 = 15;
int kMaxLength16 = 16;
int kIfscCodeLength11 = 11;
String kSearchRegXText = "[0-9a-zA-Z]";
String kNoHpaFound = "COL10019";
int kPageSize = 10;
String kObscuringCharacterX = "X";
int kNotificationThresholdPeriod = 7;
int kNotificationThresholdPeriodOffline= 1;
int kMaxDaysToShowResendReceipt=90;
int kFontBold = 2;
int kFontNormal = 1;
int kFontSize1 = 1;
int kFontSize2 = 2;
int kFontAlignLeft = 0;
int kFontAlignCenter = 1;
int kMaxTransactionsToShowPrintReceipt=3;
List<String> kShowPrintReceiptModes = ["cash","dd","cheque"];

//Create Singleton class to hold app level data
String? loggedInUserName = "";
String? loggedInUserMobileNumber = "";
String? loggedInUserEmail = "";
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

enum NavigationFrom {
  paymentBottomTab,
  ptpMomBottomTab,
}

class LocalStorageKey {
  static const String lastAllocAccSyncDate = "fe_lastAllocAccSyncDate";
  static const String inProgressAllocAccSyncDate =
      "fe_inProgressAllocAccSyncDate";
  static const String inProgressAllocAccCurrentPageNumber =
      "fe_inProgressAllocAccCurrentPageNumber";
}

class NetworkConstants {
  static const String error = "error"; // from backend
}

class ApiPageConstants {
  static const String recordPtpPage = "Record PTP";
  static const String collectPaymentPage = "Collect Payment";
}

class DatabaseConstants {
  static const String created = "Created";
  static const String failed = "Failed";
  static const String completed = "Completed";
  static const String ptp = "Ptp";
  static const String payment = "Payment";
  static const String assigned = "Assigned";
  static const String unassigned = "Unassigned";
  static const String finnOne = "FINNONE";
  static const String autoFin = "AUTOFIN";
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
}
