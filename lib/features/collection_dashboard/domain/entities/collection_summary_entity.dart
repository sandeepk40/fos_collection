class CollectionSummaryEntity {
  final CollectionSummaryType type;
  final List<CollectionSummaryMetrics> collectionSummaryMetrics;
  final List<CollectionSummaryActivity> activityDetails;

  CollectionSummaryEntity({
    required this.type,
    required this.collectionSummaryMetrics,
    required this.activityDetails,
  });
}

enum CollectionSummaryType {
  ftd,
  mtd,
  undefined,
}

class CollectionSummaryMetrics {
  final CollectionSummaryMetricsType type;
  final double value;
  final String? unit;

  CollectionSummaryMetrics({
    required this.type,
    required this.value,
    this.unit = "L",
  });
}

enum CollectionSummaryMetricsType {
  totalCollection,
  cashDdChkCollection,
  digitalCollection,
  undefined
}

class CollectionSummaryActivity {
  final CollectionSummaryActivityType type;
  final String value;
  final String? unit;

  CollectionSummaryActivity({
    required this.type,
    required this.value,
    this.unit = "",
  });
}

enum CollectionSummaryActivityType {
  customersContacted,
  customersVisited,
  receiptsIssued,
  ptpCount,
  ptpDuevsBroken,
  undefined
}
