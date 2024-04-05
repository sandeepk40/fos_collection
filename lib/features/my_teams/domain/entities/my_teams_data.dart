import "../../../collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";
import "../../../common/master_config.dart";
import "../../../my_calendar/domain/entities/reportee_entity.dart";
import "../../../widgets/collections_sticky_table/collection_metric_entity.dart";

class MyTeamsData {
  final List<TeamsSummaryData> myTeamsData;
  MyTeamsData({this.myTeamsData = const []});
}

class TeamsSummaryData{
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


