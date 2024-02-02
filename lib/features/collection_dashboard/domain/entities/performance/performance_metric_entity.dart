
import "performance_metric_type.dart";

class PerformanceMetricEntity {
  final String? unit;
  final double value;
  final PerformanceMetricType type;

  PerformanceMetricEntity(
      {this.unit = "%", required this.value, required this.type});
}
