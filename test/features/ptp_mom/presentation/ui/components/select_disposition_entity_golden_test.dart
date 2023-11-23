import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/mode_of_contact_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/record_ptp_mom_screen.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );
  List<String> modeOfContact = [kCall, kVisit];

  testGoldens(
    "Select Disposition Entity",
        (tester) async {
      builder
        ..addScenario(
          "Select Disposition Entity",
            // SubDispositionWidget(state: null,)
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "record_ptp_mode_of_contact_golden_test");
    },
  );
}
