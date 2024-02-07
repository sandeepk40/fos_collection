import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/common/components/contact_numbers_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/fc_contact_details_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  Widget buildContactDetailsWidget(bool isNumberValid, bool showOptionMenu) {
    ContactNumberEntity contactEntity = ContactNumberEntity();
    contactEntity.type = "Mobile number";
    contactEntity.phoneNumber = "9769576841";
    return SizedBox(
      width: 300.0,
      height: 100.0,
      child: FcContactDetailsWidget(
        contactActionItemType: ContactActionItemType.sms,
        contactEntity: contactEntity,
        itemIndex: 0,
      ),
    );
  }

  testGoldens(
    "Contact Details Widget Test",
    (tester) async {
      builder
        ..addScenario(
          "Contact Details with valid number",
          buildContactDetailsWidget(false, true),
        )
        ..addScenario(
          "Contact Details without valid number",
          buildContactDetailsWidget(true, false),
        );
      // await Future.delayed(const Duration(seconds: 1));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "contact_details_widget_golden_test");
    },
  );
}
