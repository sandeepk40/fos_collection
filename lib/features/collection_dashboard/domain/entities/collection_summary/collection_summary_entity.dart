import "collection_summary_activity_type.dart";
import "collection_summary_metrics_type.dart";
import "collection_summary_type.dart";

class CollectionSummaryEntity {
  final CollectionSummaryType type;
  List<CollectionSummaryMetricsEntity> collectionSummaryMetrics;
  List<CollectionSummaryActivityEntity> activityDetails;

  CollectionSummaryEntity({
    required this.type,
    required this.collectionSummaryMetrics,
    required this.activityDetails,
  });
}

class CollectionSummaryMetricsEntity {
  final CollectionSummaryMetricsType type;
  final double value;
  final String? unit;

  CollectionSummaryMetricsEntity({
    required this.type,
    required this.value,
    this.unit = "₹",
  });
}

class CollectionSummaryActivityEntity {
  final CollectionSummaryActivityType type;
  final String value;
  final String? unit;

  CollectionSummaryActivityEntity({
    required this.type,
    required this.value,
    this.unit = "",
  });
}
