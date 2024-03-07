import "../../../../common/master_config.dart";

class PerformanceMetricEntity {
  final double value;
  final String type;
  int order;
  String? title;
  DashboardItemFormat format;

  PerformanceMetricEntity({
    required this.value,
    required this.type,
    required this.title,
    this.order = 0,
    this.format = DashboardItemFormat.none,
  });
}
