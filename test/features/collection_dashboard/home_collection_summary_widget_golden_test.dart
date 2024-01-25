import "package:flutter_test/flutter_test.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
        () {
          builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1);
        } ,
  );

  /*testGoldens(
    "Home Collection Summary Widget",
        (tester) async {
      builder
        ..addScenario(
            "FTD Selection",
            Flexible(child: HomeCollectionSummaryWidget())
        )..addScenario(
          "MTD Selection",
          Flexible(child: HomeCollectionSummaryWidget()..groupValue = 1)
      );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "home_collection_summary_widget_golden");
    },
  );*/
}