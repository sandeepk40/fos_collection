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
int kMaxLength15 = 15;
int kMaxLength16 = 16;
String kSearchRegXText = "[0-9a-zA-Z]";
String kNoHpaFound = "COL10019";
int kPageSize = 10;

//Create Singleton class to hold app level data
String? loggedInUserName = "";
String? loggedInUserMobileNumber = "";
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

enum NavigationFrom{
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
