class CollectionSummaryEntity {
  final double totalCollection;
  final double cashDdChkCollection;
  final double digitalCollection;
  final CollectionSummaryType type;
  final CollectionSummaryActivityDetails activityDetails;

  CollectionSummaryEntity({
    required this.type,
    required this.totalCollection,
    required this.cashDdChkCollection,
    required this.digitalCollection,
    required this.activityDetails,
  });
}

class CollectionSummaryActivityDetails {
  final double customersContacted;
  final double customersVisited;
  final double receiptsIssued;
  final double ptpCount;
  final String ptpDuevsBroken;

  CollectionSummaryActivityDetails({
    required this.customersContacted,
    required this.customersVisited,
    required this.receiptsIssued,
    required this.ptpCount,
    required this.ptpDuevsBroken,
  });
}

enum CollectionSummaryType {
  ftd,
  mtd,
  undefined,
}
