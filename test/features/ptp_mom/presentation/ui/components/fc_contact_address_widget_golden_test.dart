import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_address_details_widget.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_contact_address_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  List<ContactAddressEntity> getAddressList() {
    List<ContactAddressEntity> listRecordPtpAdressEntity = [];
    ContactAddressEntity recordPtpMomAddressEntity;
    recordPtpMomAddressEntity = ContactAddressEntity();
    recordPtpMomAddressEntity.type = "Permanent address";
    recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
    recordPtpMomAddressEntity.addressLine2 =
        "S.K Marg,Palghar, Maharashtra 401404";
    listRecordPtpAdressEntity.add(recordPtpMomAddressEntity);

    recordPtpMomAddressEntity = ContactAddressEntity();
    recordPtpMomAddressEntity.type = "Current address";
    recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
    recordPtpMomAddressEntity.addressLine2 =
        "S.K Marg,Palghar, Maharashtra 401404";
    listRecordPtpAdressEntity.add(recordPtpMomAddressEntity);

    recordPtpMomAddressEntity = ContactAddressEntity();
    recordPtpMomAddressEntity.type = "Office address";
    recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
    recordPtpMomAddressEntity.addressLine2 =
        "S.K Marg,Palghar, Maharashtra 401404";
    listRecordPtpAdressEntity.add(recordPtpMomAddressEntity);

    return listRecordPtpAdressEntity;
  }

  testWidgets("Tap on Address", (tester) async {
    List<ContactAddressEntity> listAddress = [];
    ContactAddressEntity recordPtpMomAddressEntity = ContactAddressEntity();
    recordPtpMomAddressEntity.type = "Current address";
    recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
    recordPtpMomAddressEntity.addressLine2 =
    "S.K Marg,Palghar, Maharashtra 401404";
    listAddress.add(recordPtpMomAddressEntity);

    Widget testWidget = MediaQuery(
        data: MediaQueryData(),
        child: MaterialApp(
            home: Scaffold(
                body: SizedBox(
                  width: 300.0,
                  height: 500.0,
                  child: FcContactAddressWidget(
                    listAdressEntity: listAddress,
                    onAddressSelection: (entity, index) {},
                  ),
                ))));

    // Build the widget.
    await tester.pumpWidget(testWidget);
    await tester.tap(find.byType(FcAddressDetailsWidget).last);
    await tester.tap(find.byType(GestureDetector).last);
    // Rebuild the widget with the new item.
    await tester.pump();
    // Ensure that the item is no longer on screen.
    expect(find.text("hi"), findsNothing);
  });

  Widget buildAddressListWidget() {
    return SizedBox(
      width: 300.0,
      height: 500.0,
      child: FcContactAddressWidget(
        listAdressEntity: getAddressList(),
      ),
    );
  }

  testGoldens(
    "Contact Details Widget Test",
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
      await screenMatchesGolden(
          tester, "fc_contact_address_widget_golden_test");
    },
  );
}
