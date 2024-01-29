import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/collection_summary/collection_toggle_button_widget.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/header/home_header_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../common/testable_widget_wrapper.dart";
void main() {
  var builder;

  setUp(
        () {
      builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1);
    } ,
  );

  testGoldens(
    "Home Screen Header Widget",
        (tester) async {
      builder
          .addScenario(
            "Header Widget",
          HomeHeaderWidget(
            xoXoDayIncentive: "10,000",
            xoXoDayUrl: "",
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "home_screen_header_widget_golden");
    },
  );
}