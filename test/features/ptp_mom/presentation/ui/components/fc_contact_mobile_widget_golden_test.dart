import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_number_entity.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_contact_address_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_contact_details_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_contact_mobile_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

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

  Widget buildAddressListWidget() {
    return SizedBox(
      width: 300.0,
      height: 500.0,
      child: FcContactMobileWidget(
        listContactEntity: getContactsList(),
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
        child: MaterialApp(
            home: Scaffold(
                body: SizedBox(
          width: 300.0,
          height: 500.0,
          child: FcContactMobileWidget(
            listContactEntity: listContacts,
            onContactSelection: (entity, index) {},
          ),
        ))));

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
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "fc_contact_mobile_widget_golden_test");
    },
  );
}
