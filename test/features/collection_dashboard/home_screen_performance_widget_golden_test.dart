import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/performance/performance_metric_entity.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/performance/performance_metric_type.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/performance/home_performance_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../common/testable_widget_wrapper.dart";

void main() {
  var builder;
  List<PerformanceMetricEntity> performanceMetricList = [
    PerformanceMetricEntity(
      type: PerformanceMetricType.collectionEfficiency,
      value: 67.0,
    ),
    PerformanceMetricEntity(
      type: PerformanceMetricType.cdEfficiency,
      value: 69.0,
    ),
    PerformanceMetricEntity(
      type: PerformanceMetricType.forwardFlowCases,
      value: 7.0,
    ),
    PerformanceMetricEntity(
      type: PerformanceMetricType.is30Plus6MOB,
      value: 17.0,
    ),
    PerformanceMetricEntity(
      type: PerformanceMetricType.ageing1FFPerf,
      value: 17.0,
    ),
    PerformanceMetricEntity(
      type: PerformanceMetricType.pnpaCount,
      value: 17.0,
    ),
    PerformanceMetricEntity(
      type: PerformanceMetricType.nilODToLivePercent,
      value: 17.0,
    ),
    PerformanceMetricEntity(
      type: PerformanceMetricType.totalAmountCollected,
      value: 17.0,
    ),
    PerformanceMetricEntity(
      type: PerformanceMetricType.bdBook,
      value: 17.0,
    ),
    PerformanceMetricEntity(
      type: PerformanceMetricType.undefined,
      value: 17.0,
    ),
  ];

  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1);
    },
  );

  testGoldens(
    "Home Screen Performance Widget",
    (tester) async {
      builder.addScenario(
          "Performance",
          Flexible(
              child: HomePerformanceWidget(
                  performanceMetricList: performanceMetricList)));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "home_screen_performance_widget_golden");
    },
  );
}
