import "../../features/common/collection_summary/domain/sync_status.dart";

class CollectionDashboardDataSyncInfo {
  CollectionDashboardDataSyncInfo._privateConstructor();

  static final CollectionDashboardDataSyncInfo _instance =
      CollectionDashboardDataSyncInfo._privateConstructor();

  factory CollectionDashboardDataSyncInfo() {
    return _instance;
  }

  bool isDataRefreshStarted = false;
  SyncStatus syncStatus = SyncStatus.none;

  void startDataRefresh() {
    isDataRefreshStarted = true;
  }

  void resetDataRefresh() {
    isDataRefreshStarted = false;
  }
}
