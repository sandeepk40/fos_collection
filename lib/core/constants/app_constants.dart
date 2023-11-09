int databaseSchemaVersion = 7;
int kNextEightDays = 8;
int kStartTimeHour = 8;
int kEndTimeHour = 19;

class LocalStorageKey {
  static const String lastAllocAccSyncDate = "fe_lastAllocAccSyncDate";
  static const String inProgressAllocAccSyncDate =
      "fe_inProgressAllocAccSyncDate";
  static const String inProgressAllocAccCurrentPageNumber =
      "fe_inProgressAllocAccCurrentPageNumber";
}
