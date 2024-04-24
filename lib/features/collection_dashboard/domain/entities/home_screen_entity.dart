import "../../../common/collection_summary/domain/sync_status.dart";
import "collection_summary/collection_summary_entity.dart";
import "my_task/my_task_entity.dart";
import "performance/performance_metric_entity.dart";

class HomeScreenEntity {
  late String? xoxodayIncentive;
  late String? xoxodayUrl;
  late List<PerformanceMetricEntity> performanceMetricList;
  late List<MyTaskEntity> myTasksList;
  late List<CollectionSummaryEntity> myCollectionSummary;
  late bool isSuperVisor;
  late SyncStatus syncStatus;
  late DateTime? lastSynced;

  HomeScreenEntity({
    String? xoxodayIncentive,
    String? xoxodayUrl,
    List<PerformanceMetricEntity>? performanceMetricList,
    List<MyTaskEntity>? myTasksList,
    List<CollectionSummaryEntity>? myCollectionSummary,
    bool? isSuperVisor,
    this.syncStatus = SyncStatus.none,
    this.lastSynced,
  }) {
    this.xoxodayIncentive = xoxodayIncentive ?? "";
    this.xoxodayUrl = xoxodayUrl ?? "";
    this.performanceMetricList = performanceMetricList ?? [];
    this.myTasksList = myTasksList ?? [];
    this.myCollectionSummary = myCollectionSummary ?? [];
    this.isSuperVisor = isSuperVisor ?? false;
  }

  HomeScreenEntity copyWith({SyncStatus? status, DateTime? lastSyncedTime}) {
    return HomeScreenEntity(
      xoxodayIncentive: xoxodayIncentive,
      xoxodayUrl: xoxodayUrl,
      performanceMetricList: performanceMetricList,
      myTasksList: myTasksList,
      myCollectionSummary: myCollectionSummary,
      isSuperVisor: isSuperVisor,
      syncStatus: status ?? syncStatus,
      lastSynced: lastSyncedTime ?? lastSynced,
    );
  }
}
