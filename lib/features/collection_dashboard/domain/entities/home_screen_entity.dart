import "performance_metric_entity.dart";

class HomeScreenEntity {
  final List<PerformanceMetricEntity> performanceMetricList = [
    PerformanceMetricEntity(
        value: 80.150, type: PerformanceMetricType.collectiveEfficiency),
    PerformanceMetricEntity(
        value: 20.340, type: PerformanceMetricType.currentDueEfficiency),
    PerformanceMetricEntity(
        value: 40.660, type: PerformanceMetricType.forwardFlow),
    PerformanceMetricEntity(
        value: 80.5560, type: PerformanceMetricType.thirtyPlusSixMOB),
    PerformanceMetricEntity(
        value: 30.660, type: PerformanceMetricType.ageing1FF),
    PerformanceMetricEntity(
        value: 60.660, type: PerformanceMetricType.pnPaCountResolution),
  ];

  HomeScreenEntity();

}
