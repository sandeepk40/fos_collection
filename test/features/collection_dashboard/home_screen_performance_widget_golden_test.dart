import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/performance/performance_metric_entity.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/performance/home_performance_widget.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;
  List<PerformanceMetricEntity> performanceMetricList = [
    PerformanceMetricEntity(
      type: "collectionEfficiency",
      value: 67.0,
      title: "collectionEfficiency",
      format: DashboardItemFormat.percentage,
    ),
    PerformanceMetricEntity(
      type: "cdEfficiency",
      title: "cdEfficiency",
      value: 69.0,
      format: DashboardItemFormat.percentage,
    ),
    PerformanceMetricEntity(
      type: "forwardFlowCases",
      title: "forwardFlowCases",
      value: 7.0,
      format: DashboardItemFormat.percentage,
    ),
    PerformanceMetricEntity(
      type: "Collected",
      title: "Collected",
      value: 150000000,
      format: DashboardItemFormat.amount,
    ),
  ];

  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1);
    },
  );

  testGoldens(
    "Home Screen Performance Widget Online",
    (tester) async {
      builder.addScenario(
          "Performance",
          Flexible(
              child: HomePerformanceWidget(
            performanceMetricList: performanceMetricList,
            isOnline: true,
          )));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "home_screen_performance_widget_golden");
    },
  );

  testGoldens(
    "Home Screen Performance Widget Offline",
    (tester) async {
      performanceMetricList = [
        PerformanceMetricEntity(
          type: "collectionEfficiency",
          value: 67.0,
          title: "collectionEfficiency",
          format: DashboardItemFormat.percentage,
        ),
        PerformanceMetricEntity(
          type: "cdEfficiency",
          title: "cdEfficiency",
          value: 69.0,
          format: DashboardItemFormat.percentage,
        ),
        PerformanceMetricEntity(
          type: "forwardFlowCases",
          title: "forwardFlowCases",
          value: 7.0,
          format: DashboardItemFormat.percentage,
        ),
        PerformanceMetricEntity(
          type: "Collected",
          title: "Collected",
          value: 1500000,
          format: DashboardItemFormat.amount,
        ),
      ];
      builder.addScenario(
          "Performance",
          Flexible(
              child: HomePerformanceWidget(
            performanceMetricList: performanceMetricList,
            isOnline: false,
          )));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "home_screen_performance_widget_offline_golden");
    },
  );
}
