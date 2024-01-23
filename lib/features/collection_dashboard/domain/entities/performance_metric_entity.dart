class PerformanceMetricEntity {
  final String? unit;
  final double value;
  final PerformanceMetricType type;

  PerformanceMetricEntity(
      {this.unit = "%", required this.value,  required this.type});
}

enum PerformanceMetricType {
  collectiveEfficiency,
  currentDueEfficiency,
  forwardFlow,
  thirtyPlusSixMOB,
  ageing1FF,
  pnPaCountResolution,
  nilOdToLiveCases,
  collected,
  bDBook,
}
