import "dart:collection";

import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/repayment_schedule_details_widget.dart";
import "package:fos_collection/features/accounts/repayment_schedule/domain/entities/repayment_schedule_list_entity.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );
  LinkedHashMap<String, String> getRepaymentScheduleDetails() {
    RepaymentScheduleListEntity entity = RepaymentScheduleListEntity();
    return entity.getRepaymentScheduleBasicDetails(
      instalmentType: "Equated",
      amountFinanced: 600000.00,
      tenure: 12,
      rate: 15.00,
    );
  }

  testGoldens(
    "Repayment Schedule Details",
    (tester) async {
      builder.addScenario(
        "Repayment Schedule",
        Container(
            padding: const EdgeInsets.all(24),
            child: RepaymentScheduleDetailsWidget(
              keyValueHash: getRepaymentScheduleDetails(),
            )),
      );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "repayment_schedule_details_golden_test");
    },
  );
}
