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

class LocalStorageKey {
  static const String lastAllocAccSyncDate = "fe_lastAllocAccSyncDate";
  static const String inProgressAllocAccSyncDate =
      "fe_inProgressAllocAccSyncDate";
  static const String inProgressAllocAccCurrentPageNumber =
      "fe_inProgressAllocAccCurrentPageNumber";
}
