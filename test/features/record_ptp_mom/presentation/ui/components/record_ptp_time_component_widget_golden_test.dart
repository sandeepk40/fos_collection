import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import 'package:fos_collection/features/ptp_mom/presentation/ui/components/record_ptp_time_component_widget.dart';
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Record PTP Time Component",
    (tester) async {
      builder
        ..addScenario(
          "Time Component DropDown",
          RecordPtpTimeComponentWidget(
            onDropDownSelection: (String? val) {},
            onEditableChange: (bool editable) {},
            selectedDateTime: DateTime.now(),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "record_ptp_time_component_golden_test");
    },
  );
}
