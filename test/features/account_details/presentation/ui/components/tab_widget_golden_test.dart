import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/tab_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "TabWidget Golden Test",
    (tester) async {
      builder.addScenario(
          "Tabs",
          SizedBox(
            height: 420,
            child: DefaultTabController(
              length: 2,
              child: TabWidget(
                key: UniqueKey(),
                tabTitles: const ["Tab 1", "Tab 2"],
                tabContent: const [Text("Inside Tab 1"), Text("Inside Tab 2")],
              ),
            ),
          ));

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "tab_widget_golden_test");
    },
  );
}
