import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/quick_links/presentation/widget/quick_links_item_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Quick Links Item Widget",
    (tester) async {
      builder
        ..addScenario(
            "Quick Link Item Component",
            QuickLinksItemWidget(
              itemName: "",
              onIconPressed: () {},
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "quick_link_item_component_golden_test");
    },
  );
}
