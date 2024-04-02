import "package:dls/colors/app_color.dart";
import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/supervisor_visit_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Supervisor Visit Widget Component",
    (tester) async {
      builder
        ..addScenario(
          "Supervisor Visit Selected Status false",
          SuperVisorVisitWidget(selectedSupervisorVisitStatus: false),
        )
        ..addScenario(
          "Supervisor Visit Selected Status true",
          SuperVisorVisitWidget(selectedSupervisorVisitStatus: true),
        )
        ..addScenario(
          "Supervisor Visit Selected Status true and disable",
          SuperVisorVisitWidget(
            selectedSupervisorVisitStatus: true,
            appColor: AppColor.primary_disabled_grey,
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "supervisor_visit_golden_test");
    },
  );
}
