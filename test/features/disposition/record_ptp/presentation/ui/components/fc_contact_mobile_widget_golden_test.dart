import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/common/components/contact_number_list_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/fc_contact_details_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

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

  Widget buildAddressListWidget() {
    return SizedBox(
      width: 300.0,
      height: 500.0,
      child: ContactNumberListWidget(
        listContactEntity: getContactsList(),
        onTapContactItem: (contactNumberEntity, selectedIndex) {},
      ),
    );
  }

  testWidgets("Tap on Contact", (tester) async {
    List<ContactNumberEntity> listContacts = [];
    ContactNumberEntity contactEntity;
    contactEntity = ContactNumberEntity();
    contactEntity.type = "Mobile number";
    contactEntity.phoneNumber = "9769576841";
    listContacts.add(contactEntity);

    Widget testWidget = MediaQuery(
        data: MediaQueryData(),
        child: TestableWidgetWrapper(
          childWidget: Scaffold(
              body: SizedBox(
            width: 300.0,
            height: 500.0,
            child: ContactNumberListWidget(
              contactActionItemType: ContactActionItemType.call,
              listContactEntity: listContacts,
              onTapContactItem: (entity, selectedIndex) {},
            ),
          )),
        ));

    // Build the widget.
    await tester.pumpWidget(testWidget);
    await tester.tap(find.byType(FcContactDetailsWidget).last);
    await tester.tap(find.byType(GestureDetector).last);
    // Rebuild the widget with the new item.
    await tester.pump();
    // Ensure that the item is no longer on screen.
    expect(find.text("hi"), findsNothing);
  });

  testGoldens(
    "Contact Mobile Widget Test",
    (tester) async {
      builder
        ..addScenario(
          "Address List Widget",
          buildAddressListWidget(),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "fc_contact_mobile_widget_golden_test");
    },
  );
}
