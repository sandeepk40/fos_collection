import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/my_task/my_task_entity.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/my_task/my_task_type.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/mytasks/home_my_tasks_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../common/testable_widget_wrapper.dart";

void main() {
  var builder;
  List<MyTaskEntity> myTasksList = [
    MyTaskEntity(
      type: MyTaskType.casesToday,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.cashTobeDepositied,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.ffContracts,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.is30Plus6MOBContracts,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.lastPlusCurrentMonthUnpaid,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.ageing1FF,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.ageing3FF,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.stage3Contracts,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.is3PlusBrokenPTP,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.ageing2FF,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.unpaidCCcases,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.ageing4to12FF,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.fiAssigned,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.repoStock,
      value: 67.0,
    ),
    MyTaskEntity(
      type: MyTaskType.undefined,
      value: 67.0,
    ),
  ];

  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1);
    },
  );

  testGoldens(
    "Home Screen MyTasks Widget",
    (tester) async {
      builder.addScenario(
          "MyTasks",
          Flexible(
              child: SizedBox(
            width: 400,
            child: HomeMyTasksWidget(myTasksEntityList: myTasksList, onItemSelected: (MyTaskType ) {  }, ),
          )));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "home_screen_my_tasks_widget_golden");
    },
  );
}
