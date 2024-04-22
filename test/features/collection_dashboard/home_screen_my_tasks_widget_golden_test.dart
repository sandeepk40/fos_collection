import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/my_task/my_task_entity.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/my_task/my_task_type.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/mytasks/home_my_tasks_widget.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;
  List<MyTaskEntity> myTasksList = [
    MyTaskEntity(
      taskType: MyTaskType.casesToday,
      value: 67.0,
      title: "casesToday",
      type: "casesToday",
    ),
    MyTaskEntity(
      taskType: MyTaskType.cashTobeDepositied,
      value: 67.0,
      title: "cashTobeDepositied",
      type: "cashTobeDepositied",
      format: DashboardItemFormat.amount,
    ),
    MyTaskEntity(
      taskType: MyTaskType.ffContracts,
      value: 67.0,
      title: "ffContracts",
      type: "ffContracts",
    ),
    MyTaskEntity(
      taskType: MyTaskType.is30Plus6MOBContracts,
      value: 67.0,
      title: "is30Plus6MOBContracts",
      type: "is30Plus6MOBContracts",
    ),
    MyTaskEntity(
      taskType: MyTaskType.lastPlusCurrentMonthUnpaid,
      value: 67.0,
      title: "lastPlusCurrentMonthUnpaid",
      type: "lastPlusCurrentMonthUnpaid",
    ),
    MyTaskEntity(
      taskType: MyTaskType.ageing1FF,
      value: 67.0,
      title: "ageing1FF",
      type: "ageing1FF",
    ),
    MyTaskEntity(
      taskType: MyTaskType.ageing3FF,
      value: 67.0,
      title: "ageing3FF",
      type: "ageing3FF",
    ),
    MyTaskEntity(
      taskType: MyTaskType.stage3Contracts,
      value: 67.0,
      title: "stage3Contracts",
      type: "stage3Contracts",
    ),
    MyTaskEntity(
      taskType: MyTaskType.is3PlusBrokenPTP,
      value: 67.0,
      title: "is3PlusBrokenPTP",
      type: "is3PlusBrokenPTP",
    ),
    MyTaskEntity(
      taskType: MyTaskType.ageing2FF,
      value: 67.0,
      title: "ageing2FF",
      type: "ageing2FF",
    ),
    MyTaskEntity(
      taskType: MyTaskType.unpaidCCcases,
      value: 67.0,
      title: "unpaidCCcases",
      type: "unpaidCCcases",
    ),
    MyTaskEntity(
      taskType: MyTaskType.ageing4to12FF,
      value: 67.0,
      title: "ageing4to12FF",
      type: "ageing4to12FF",
    ),
    MyTaskEntity(
      taskType: MyTaskType.fiAssigned,
      value: 67.0,
      title: "fiAssigned",
      type: "fiAssigned",
    ),
    MyTaskEntity(
      taskType: MyTaskType.repoStockCount,
      value: 67.0,
      title: "repoStock",
      type: "repoStock",
    ),
    MyTaskEntity(
      taskType: MyTaskType.undefined,
      value: 67.0,
      title: "undefined",
      type: "undefined",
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
            child: HomeMyTasksWidget(
              myTasksEntityList: myTasksList,
              onItemSelected: (myTaskType) {},
            ),
          )));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "home_screen_my_tasks_widget_golden");
    },
  );
}
