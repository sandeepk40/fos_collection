import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/home_my_activity.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  //TODO: Need to work
  // testGoldens(
  //   "My Activity",
  //       (tester) async {
  //     builder
  //       ..addScenario(
  //           "Home My Activity Card",
  //           Container(
  //               width: 450,
  //               height: 200,
  //               child:Column(
  //                 children: [
  //                   const MyActivityHeader(),
  //                   const SizedBox(height: 12),
  //                   MyActivityDetails(),
  //                 ],
  //               )
  //           )
  //       );
  //     await tester.pumpWidgetBuilder(builder.build(),
  //         wrapper: materialAppWrapper(
  //           theme: AppTheme.lightTheme,
  //         ));
  //     await screenMatchesGolden(tester, "home_performance_card_golden");
  //   },
  // );
}
