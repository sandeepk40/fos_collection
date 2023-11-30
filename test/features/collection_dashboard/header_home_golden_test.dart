import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/screens/home_screen.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  Widget buildHeaderWithOnline() {
    return SizedBox(
      width: 300.0,
      height: 60.0,
      child: HomeSecondHeader(
        title: "Hi, Swapnil",
        isOffline: false,
        roleCount: 1,
      ),
    );
  }

  Widget buildHeaderWithOnlineAndToggle() {
    return SizedBox(
      width: 400.0,
      height: 60.0,
      child: HomeSecondHeader(
        title: "Hi, Swapnil",
        isOffline: false,
        roleCount: 2,
      ),
    );
  }

  Widget buildHeaderWithOffline() {
    return SizedBox(
      width: 300.0,
      height: 60.0,
      child: HomeSecondHeader(
        title: "Hi, Swapnil",
        isOffline: true,
        roleCount: 1,
      ),
    );
  }

  Widget buildHeaderWithOfflineAndToggle() {
    return SizedBox(
      width: 400.0,
      height: 60.0,
      child: HomeSecondHeader(
        title: "Hi, Swapnil",
        isOffline: true,
        roleCount: 2,
      ),
    );
  }

  testGoldens(
    "Home profile header Test",
        (tester) async {
      builder
        ..addScenario(
          "Header with Online and one Role",
          buildHeaderWithOnline(),
        )
        ..addScenario(
          "Header with Online and more Role",
          buildHeaderWithOnlineAndToggle(),
        )
        ..addScenario(
          "Header with Offline and one Role",
          buildHeaderWithOffline(),
        )
        ..addScenario(
          "Header with Offline and more Role",
          buildHeaderWithOfflineAndToggle(),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(
          tester, "home_header_golden");
    },
  );
}
