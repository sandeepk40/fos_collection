import "../../../collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";
import "../../../common/collection_summary/domain/sync_status.dart";
import "../../../common/master_config.dart";
import "../../../my_calendar/domain/entities/reportee_entity.dart";
import "../../../widgets/collections_sticky_table/collection_metric_entity.dart";

class MyTeamsData {
  final List<TeamsSummaryData> myTeamsData;
  final SyncStatus syncStatus;
  final DateTime? lastSynced;

  MyTeamsData({
    this.myTeamsData = const [],
    this.syncStatus = SyncStatus.none,
    this.lastSynced,
  });

  MyTeamsData copyWith(
      {List<TeamsSummaryData>? teamsData,
      SyncStatus? status,
      DateTime? lastSyncedTime}) {
    return MyTeamsData(
        myTeamsData: teamsData ?? myTeamsData,
        syncStatus: status ?? syncStatus,
        lastSynced: lastSyncedTime ?? lastSynced);
  }
}

class TeamsSummaryData {
  final CollectionSummaryType type;
  final TeamsMetricsData<CollectionsMetricEntity> collections;
  final TeamsMetricsData<CollectionsMetricEntity> activities;

  TeamsSummaryData({
    required this.type,
    required this.collections,
    required this.activities,
  });
}

class TeamsMetricsData<CollectionsMetricEntity> {
  final List<DashboardDataValueEntity> headerRows;
  final Map<ReporteeEntity, List<CollectionsMetricEntity>> dataEntries;
  final int totalCount;

  TeamsMetricsData({
    required this.headerRows,
    required this.totalCount,
    required this.dataEntries,
  });
}
