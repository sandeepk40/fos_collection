import "../../../../common/master_config.dart";

class PerformanceMetricEntity {
  final double value;
  final String type;
  String? title;
  DashboardItemFormat format;

  PerformanceMetricEntity({
    required this.value,
    required this.type,
    required this.title,
    this.format = DashboardItemFormat.none,
  });
}
