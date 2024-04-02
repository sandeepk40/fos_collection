import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/roll_rate/domain/entities/roll_rate_entity.dart";
import "package:fos_collection/features/roll_rate/presentation/ui/widgets/roll_rate_table_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;
  List<RollRateEntity> tableData = [
    RollRateEntity(
        ageing: "1",
        noOfContracts: 4,
        parameter: "Rollback",
        percentage: 40.23),
    RollRateEntity(
        ageing: "2",
        noOfContracts: 2,
        parameter: "Forward flow",
        percentage: 20.12),
    RollRateEntity(
        ageing: "3",
        noOfContracts: 2,
        parameter: "Stabilized",
        percentage: 20.12),
    RollRateEntity(
        ageing: "4",
        noOfContracts: 2,
        parameter: "Normal flow",
        percentage: 20),
  ];

  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1);
    },
  );

  testGoldens(
    "RollRate Table Widget",
    (tester) async {
      builder.addScenario(
          "Roll Rate",
          Flexible(
              child: SizedBox(
            height: 300,
            child: RollRateTableWidget(tableData: tableData),
          )));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "roll_rate_table_widget_golden");
    },
  );
}
