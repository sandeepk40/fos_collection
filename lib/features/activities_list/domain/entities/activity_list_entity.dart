import "../../../common/master_config.dart";
import "../../../widgets/collections_sticky_table/collection_metric_entity.dart";

class ActivityListEntity {
  final List<DashboardDataValueEntity> headerRows;
  final Map<String?, List<CollectionsMetricEntity>>? dataEntries;

  ActivityListEntity({required this.headerRows, required this.dataEntries});
}
