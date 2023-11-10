import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_time_component_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/mode_of_contact_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );
  List<String> modeOfContact = [kCall, kVisit];

  testGoldens(
    "Mode of Contact Widget Component",
        (tester) async {
      builder
        ..addScenario(
          "Mode of Contact Widget",
          ModeOfContactWidget(
            title: "Mode Of Contact",
            isMandatory: true,
            onSelected: (value) {},
            radioOptions: modeOfContact,
          ),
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
