import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/nach/nach_constants.dart";
import "package:fos_collection/features/nach/presentation/ui/components/ach_mandate_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1);
    },
  );

  testGoldens(
    "ACH Mandate Widget",
    (tester) async {
      builder
        ..addScenario(
            "ACH Selected",
            SizedBox(
              height: 30,
              child: ACHMandateWidget(
                selectedAchValue: NACHConstants.kEMandate,
                achName: NACHConstants.kEMandate,
                isValidACH: true,
                onNachSelectedValue: (value) {},
              ),
            ))
        ..addScenario(
            "ACH UnSelected",
            SizedBox(
              height: 30,
              child: ACHMandateWidget(
                selectedAchValue: NACHConstants.kScanNach,
                achName: NACHConstants.kEMandate,
                isValidACH: false,
                onNachSelectedValue: (value) {},
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "ach_mandate_widget_golden");
    },
  );

  testGoldens(
    "ACH Mandate Widget Disabled",
    (tester) async {
      builder
        ..addScenario(
            "ACH Selected",
            SizedBox(
              height: 30,
              child: ACHMandateWidget(
                selectedAchValue: NACHConstants.kEMandate,
                achName: NACHConstants.kEMandate,
                isValidACH: true,
                onNachSelectedValue: (value) {},
              ),
            ))
        ..addScenario(
            "ACH Disabled",
            SizedBox(
              height: 30,
              child: ACHMandateWidget(
                selectedAchValue: NACHConstants.kScanNach,
                achName: NACHConstants.kUpi,
                isValidACH: true,
                onNachSelectedValue: (value) {},
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "ach_mandate_disabled_widget_golden");
    },
  );
}
