import "package:dls/colors/app_color.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/collection_summary/collection_summary_type.dart";
import "package:fos_collection/features/collection_dashboard/presentation/ui/widgets/collection_summary/collection_toggle_button_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1);
    },
  );

  testGoldens(
    "Home Screen Toggle Widget",
    (tester) async {
      builder
        ..addScenario(
            "ToggleButton -- FTD Selected",
            CollectionToggleButtonWidget(
              switchColor: AppColor.primary_grey,
              items: [CollectionSummaryType.ftd, CollectionSummaryType.mtd],
              initial: CollectionSummaryType.ftd,
              //selectedToggle: [true, false],
            ))
        ..addScenario(
            "ToggleButton -- MTD Selected",
            CollectionToggleButtonWidget(
              switchColor: AppColor.primary_grey,
              items: [CollectionSummaryType.ftd, CollectionSummaryType.mtd],
              initial: CollectionSummaryType.mtd,
              //selectedToggle: [false, true],
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "collection_toggle_button_widget_golden");
    },
  );
}
