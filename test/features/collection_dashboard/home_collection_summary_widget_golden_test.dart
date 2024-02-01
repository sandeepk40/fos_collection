import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/collection_summary_entity.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/collection_summary/home_collection_summary_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../common/testable_widget_wrapper.dart";

void main() {
  var builder;

  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 0.5);
    },
  );

  CollectionSummaryEntity ftdEntity = CollectionSummaryEntity(
      type: CollectionSummaryType.ftd,
      collectionSummaryMetrics: [
        CollectionSummaryMetrics(
            value: 1000.00,
            type: CollectionSummaryMetricsType.digitalCollection),
        CollectionSummaryMetrics(
            value: 1000.00,
            type: CollectionSummaryMetricsType.cashDdChkCollection),
        CollectionSummaryMetrics(
            value: 1000.00,
            type: CollectionSummaryMetricsType.totalCollection),
      ],
      activityDetails: [
        CollectionSummaryActivity(
            unit: "%",
            type: CollectionSummaryActivityType.ptpCount,
            value: "1"),
        CollectionSummaryActivity(
            unit: "%",
            type: CollectionSummaryActivityType.ptpDuevsBroken,
            value: "1"),
        CollectionSummaryActivity(
            unit: "%",
            type: CollectionSummaryActivityType.receiptsIssued,
            value: "1"),
        CollectionSummaryActivity(
            unit: "%",
            type: CollectionSummaryActivityType.customersVisited,
            value: "1"),
        CollectionSummaryActivity(
            unit: "%",
            type: CollectionSummaryActivityType.customersContacted,
            value: "1"),
      ]);
  CollectionSummaryEntity mtdEntity = CollectionSummaryEntity(
      type: CollectionSummaryType.mtd,
      collectionSummaryMetrics: [
        CollectionSummaryMetrics(
            value: 1000.00,
            type: CollectionSummaryMetricsType.digitalCollection),
        CollectionSummaryMetrics(
            value: 100.00,
            type: CollectionSummaryMetricsType.cashDdChkCollection),
        CollectionSummaryMetrics(
            value: 1000.00,
            type: CollectionSummaryMetricsType.totalCollection),
      ],
      activityDetails: [
        CollectionSummaryActivity(
            unit: "%",
            type: CollectionSummaryActivityType.ptpCount,
            value: "1"),
        CollectionSummaryActivity(
            unit: "%",
            type: CollectionSummaryActivityType.ptpDuevsBroken,
            value: "1"),
        CollectionSummaryActivity(
            unit: "%",
            type: CollectionSummaryActivityType.receiptsIssued,
            value: "1"),
        CollectionSummaryActivity(
            unit: "%",
            type: CollectionSummaryActivityType.customersVisited,
            value: "1"),
        CollectionSummaryActivity(
            unit: "%",
            type: CollectionSummaryActivityType.customersContacted,
            value: "1"),
      ]);

  testGoldens(
    "Home Collection Summary Widget",
    (tester) async {
      builder
        ..addScenario(
            "FTD/MTD Selection",
            SizedBox(
              height: 500,
                child: HomeCollectionSummaryWidget(
              myCollectionSummary: [ftdEntity,mtdEntity],
            )));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "home_collection_summary_widget_golden");
    },
  );
}
