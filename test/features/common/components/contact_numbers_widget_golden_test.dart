import "package:dls/theme/app_theme.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/common/components/contact_numbers_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../testable_widget_wrapper.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  List<ContactNumberEntity> getContactsList() {
    List<ContactNumberEntity> listContacts = [];
    ContactNumberEntity contactEntity;
    contactEntity = ContactNumberEntity();
    contactEntity.type = "Mobile number";
    contactEntity.phoneNumber = "9769576841";
    listContacts.add(contactEntity);

    contactEntity = ContactNumberEntity();
    contactEntity.type = "Alternate mobile no.";
    contactEntity.phoneNumber = "9769576841";
    listContacts.add(contactEntity);

    contactEntity = ContactNumberEntity();
    contactEntity.type = "Office landline";
    contactEntity.phoneNumber = "9769576841";
    listContacts.add(contactEntity);

    return listContacts;
  }

  Widget buildContactNumberWidget() {
    return SizedBox(
      width: 300.0,
      height: 500.0,
      child: ContactNumbersWidget(
        contactNumberList: getContactsList(),
        onSelectedContactNumber: (value) {},
      ),
    );
  }

  testGoldens(
    "Contact Number Widget Component",
    (tester) async {
      builder
        ..addScenario(
          "Contact Number Widget",
          buildContactNumberWidget(),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "contact_number_widget_golden_test");
    },
  );
}
