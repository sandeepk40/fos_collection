import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/accordion_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Accordions Golden Test",
    (tester) async {
      builder
        ..addScenario(
          "AccordionWidget - Collapsed",
          Flexible(
            child: SizedBox(
              height: 700,
              width: 320,
              child: ListView(
                shrinkWrap: true,
                children: [
                  AccordionWidget(
                    title: "Accordion 1 Collapsed",
                    content: const SizedBox(),
                    isExpanded: false,
                    isEnable: false,
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  AccordionWidget(
                    title: "Accordion 2 Collapsed",
                    content: const SizedBox(),
                    isExpanded: false,
                    isEnable: false,
                  ),
                ],
              ),
            ),
          ),
        )
        ..addScenario(
          "AccordionWidget - Expanded",
          Flexible(
            child: SizedBox(
              height: 700,
              width: 320,
              child: ListView(
                shrinkWrap: true,
                children: [
                  AccordionWidget(
                    title: "Accordion 1 Expanded",
                    contentHeight: 50,
                    content: const Text("Accordion Content"),
                    isExpanded: true,
                  ),
                  AccordionWidget(
                    title: "Accordion 2 Collapsed",
                    content: const SizedBox(),
                    isExpanded: false,
                    isEnable: false,
                  ),
                ],
              ),
            ),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "accordion_golden_test");
    },
  );
}
