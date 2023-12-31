import "package:dls/assets/constants.dart";
import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/search_widget.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  Widget buildSearchWidgetWithXIcon() {
    return Container(
      height: 100,
      color: Colors.white,
      padding: const EdgeInsets.only(
          left: Constants.kPadding12, right: Constants.kPadding12),
      child: SearchWidget(
          searchTextMaxLength: AllocatedAccountsConstants.kMaxLength15,
          searchFieldHintText: AllocatedAccountsConstants.kSearchFieldHintText,
          searchRegXText: AllocatedAccountsConstants.kSearchRegXText,
          onClickSearchIcon: (searchText){
            //TODO
          }
      ),
    );
  }

  Widget buildSearchWidgetWithSearchIcon() {
    return Container(
      height: 100,
      color: Colors.white,
      padding: const EdgeInsets.only(
          left: Constants.kPadding12, right: Constants.kPadding12),
      child: SearchWidget(
          searchTextMaxLength: AllocatedAccountsConstants.kMaxLength15,
          searchFieldHintText: AllocatedAccountsConstants.kSearchFieldHintText,
          searchRegXText: AllocatedAccountsConstants.kSearchRegXText,
        onClickSearchIcon: (searchText){
          //TODO
        }

      ),
    );
  }

  testGoldens(
    "Search Widget Test",
    (tester) async {
      builder
        ..addScenario(
          "Search Widget With SearchIcon",
          buildSearchWidgetWithSearchIcon(),
        )
        ..addScenario(
          "Search Widget With XIcon",
          buildSearchWidgetWithXIcon(),
        );

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "search_widget_golden_test");
    },
  );
}
