import "../../common/master_config.dart";

class CollectionsMetricEntity {
  final dynamic value;
  final String type;
  int order;
  String? title;
  DashboardItemFormat format;

  CollectionsMetricEntity({
    required this.value,
    required this.type,
    required this.title,
    this.order = 0,
    this.format = DashboardItemFormat.none,
  });
}
