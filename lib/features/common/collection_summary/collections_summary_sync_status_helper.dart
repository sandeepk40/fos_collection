import "domain/sync_status.dart";

class CollectionsSummarySyncStatusHelper {
  static SyncStatus getSyncStatus(
      {DateTime? refreshTime, DateTime? lastSynced}) {
    if (lastSynced == null) {
      return SyncStatus.success;
    }
    if(refreshTime == null){
      return SyncStatus.success;
    }
    if (refreshTime.isAfter(lastSynced)) {
      return SyncStatus.inProgress;
    } else {
      return SyncStatus.success;
    }
  }
}
