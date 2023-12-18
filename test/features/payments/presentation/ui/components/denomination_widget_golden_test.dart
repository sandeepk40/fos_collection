import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/payment/domain/entities/denomination_entity.dart";
import "package:fos_collection/features/payment/presentation/ui/components/denomination_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  // testGoldens(
  //   "Record PTP Time Component",
  //       (tester) async {
  //     builder
  //       ..addScenario(
  //         "Denomination component ",
  //         DenominationWidget(
  //           denominationList: [DenominationEntity("500", 0, 0)],
  //           onDeletePressed: (value) { },
  //           onValueChanged: (int, value ) { },
  //           onAddPressed: (value) { },)
  //       );
  //     await tester.pumpWidgetBuilder(builder.build(),
  //         wrapper: materialAppWrapper(
  //           theme: AppTheme.lightTheme,
  //         ));
  //     await screenMatchesGolden(tester, "fc_denomination_component _golden_test");
  //   },
  // );
}
