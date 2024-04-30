import "package:dls/theme/app_theme.dart";
import "package:dls/widgets/search_bar/search_bar_widget.dart";
import "package:flutter_test/flutter_test.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Search Widget",
    (tester) async {
      builder
        ..addScenario(
          "",
          SearchWidget(
            searchTextMaxLength: 15,
            searchFieldHintText: "Search using HPA & Vehicle no.",
            searchRegXText: "[0-9a-zA-Z]",
            onClickSearchIcon: (searchText) {},
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "search_widget_golden_test");
    },
  );
}
