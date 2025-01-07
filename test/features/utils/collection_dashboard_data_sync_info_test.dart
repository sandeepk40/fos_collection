import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/utils/collection_dashboard_data_sync_info.dart";

void main() {
  test("check the values for function call", () {
    final collectionDashboardDataSyncInfo = CollectionDashboardDataSyncInfo();
    expect(false, collectionDashboardDataSyncInfo.isDataRefreshStarted);
    collectionDashboardDataSyncInfo.startDataRefresh();
    expect(true, collectionDashboardDataSyncInfo.isDataRefreshStarted);
    collectionDashboardDataSyncInfo.resetDataRefresh();
    expect(false, collectionDashboardDataSyncInfo.isDataRefreshStarted);
  });
}
