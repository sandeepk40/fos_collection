import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/fc_time_component_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Record PTP Time Component",
    (tester) async {
      builder
        ..addScenario(
          "Time Component DropDown",
          FcTimeComponentWidget(
            selectedTime: "8:00 AM",
            onDropDownSelection: (String? val) {},
            onEditableChange: (bool editable) {},
            selectedDateTime: DateTime.now(),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "fc_time_component_golden_test");
    },
  );
}
