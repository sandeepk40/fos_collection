class PerformanceMetricEntity {
  final String? unit;
  final double value;
  final PerformanceMetricType type;

  PerformanceMetricEntity(
      {this.unit = "%", required this.value,  required this.type});
}

enum PerformanceMetricType {
  collectionEfficiency,
  cdEfficiency,
  forwardFlowCases,
  is30Plus6MOB,
  ageing1FFPerf,
  pnpaCount,
  nilODToLivePercent,
  totalAmountCollected,
  bdBook,
  undefined,
}
