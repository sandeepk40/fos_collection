import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/accordion_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Accordions Golden Test",
    (tester) async {
      builder
        ..addScenario(
          "AccordionWidget - Collapsed",
          SizedBox(
            height: 80,
            child: AccordionWidget(
              title: "Accordion Collapsed",
              content: const Text("Accordion Content"),
              isExpanded: false,
              isEnable: true,
            ),
          ),
        );
        // ..addScenario(
        //   "AccordionWidget - Expanded",
        //   Expanded(
        //     child: AccordionWidget(
        //       title: "Accordion Expanded",
        //       content: const Text("Accordion Content"),
        //       isExpanded: true,
        //       isEnable: true,
        //     ),
        //   ),
        // );

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "accordion_golden_test");
    },
  );
}
