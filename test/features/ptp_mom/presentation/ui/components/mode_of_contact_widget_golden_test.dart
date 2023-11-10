import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/mode_of_contact_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  ModeOfContactWidget buildContactOfModeWidget(bool isMandatory) {
    List<String> modeOfContact = [kCall, kVisit];
    return ModeOfContactWidget(
      title: "Mode Of Contact",
      isMandatory: isMandatory,
      onSelected: (value) {},
    );
  }

  testGoldens(
    "Contact Mobile Widget Test",
    (tester) async {
      builder
        ..addScenario(
          "Mode of Contact Widget",
          buildContactOfModeWidget(false),
        )
        ..addScenario(
          "Mode of Contact Widget",
          buildContactOfModeWidget(true),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "mode_of_contact_widget_golden_test");
    },
  );
}
