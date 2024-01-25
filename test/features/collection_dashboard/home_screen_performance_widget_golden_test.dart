import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/home_screen_entity.dart";
import "package:fos_collection/features/collection_dashboard/domain/mapper/mapper_home_screen_entity.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/performance/home_performance_widget.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../common/testable_widget_wrapper.dart";
void main() {
  var builder;

  setUp(
        () {
      builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1);
    } ,
  );

  testGoldens(
    "Home Screen Performance Widget",
        (tester) async {
      builder
        .addScenario(
            "Performance",
            Flexible(child: HomePerformanceWidget(
                performanceMetricList:
                MapperHomeScreenEntity.filterPerformanceMetricsBasedOnUserType(
                    performanceMetricList: HomeScreenEntity()
                        .performanceMetricList,
                    userType: UserType.bau
            ))
      ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "home_screen_performance_widget_golden");
    },
  );
}