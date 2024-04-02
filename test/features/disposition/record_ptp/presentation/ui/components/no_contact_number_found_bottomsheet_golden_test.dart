import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/no_contact_number_found_bottomsheet.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;
  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );
  Widget buildNoContactWidgetWidget() {
    return SizedBox(
      width: 300.0,
      height: 500.0,
      child: NoContactBottomsheet(
        contactActionItemType: ContactActionItemType.sms,
      ),
    );
  }

  testGoldens(
    "No Contact Bottomsheet Widget",
    (tester) async {
      builder
        ..addScenario(
          "No Contact Bottomsheet Widget",
          buildNoContactWidgetWidget(),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(
          tester, "no_contact_number_found_bottomsheet_golden_test");
    },
  );
}
