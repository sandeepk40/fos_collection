import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/theme/app_theme.dart";
import "package:dls/widgets/bottom_navigation_bar/bottom_navigation_bar_widget.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  List<BottomNavigationBarItem> getBottomListItems() {
    return [
      BottomNavigationBarItem(
          icon: Column(
            children: [Icon(FOSIcons.home_icon), SizedBox(height: 8)],
          ),
          label: "Home"),
      BottomNavigationBarItem(
          icon: Column(
            children: [Icon(FOSIcons.bx_edit), SizedBox(height: 8)],
          ),
          label: "PTP/MOM"),
      BottomNavigationBarItem(
        icon: Column(
          children: [Icon(FOSIcons.coin_rupee), SizedBox(height: 8)],
        ),
        label: "Payment",
      ),
      BottomNavigationBarItem(
        icon: Column(
          children: [Icon(FOSIcons.bank_line), SizedBox(height: 8)],
        ),
        label: "Deposition",
      ),
      BottomNavigationBarItem(
        icon: Column(
          children: [Icon(FOSIcons.more_icon), SizedBox(height: 8)],
        ),
        label: "More",
      )
    ];
  }

  testGoldens(
    "Bottom Navigation Bar Widget",
    (tester) async {
      builder
        ..addScenario(
          "Selected Home",
          BottomTabBarWidget(
              bottomListItems: getBottomListItems(),
              selectedIndex: 0,
              onTapped: (value) {}),
        )
        ..addScenario(
          "Selected PTP/MOM",
          BottomTabBarWidget(
              bottomListItems: getBottomListItems(),
              selectedIndex: 1,
              onTapped: (value) {}),
        )
        ..addScenario(
          "Selected Payment",
          BottomTabBarWidget(
              bottomListItems: getBottomListItems(),
              selectedIndex: 2,
              onTapped: (value) {}),
        )
        ..addScenario(
          "Selected Deposition",
          BottomTabBarWidget(
              bottomListItems: getBottomListItems(),
              selectedIndex: 3,
              onTapped: (value) {}),
        )
        ..addScenario(
          "Selected More",
          BottomTabBarWidget(
              bottomListItems: getBottomListItems(),
              selectedIndex: 4,
              onTapped: (value) {}),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "bottom_navigation_bar_golden_test");
    },
  );
}
