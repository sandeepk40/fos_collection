import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/medical_report_image_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1);
    },
  );
  testGoldens(
    "Record PTP Medical Report Widget",
    (tester) async {
      builder
        ..addScenario(
          "Medical Report Widget",
          MedicalReportImageWidget(
            selectedMedicalReportImages: [],
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "medical_report_golden_widget");
    },
  );
}
