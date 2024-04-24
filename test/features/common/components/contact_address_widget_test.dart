import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/common/components/contact_address_list_widget.dart";
import "package:fos_collection/features/common/components/contact_address_widget.dart";

import "../testable_widget_wrapper.dart";

void main() {
  List<AddressEntity> getAddressEntityList() {
    List<AddressEntity> listAddress = [];

    AddressEntity addressEntity;
    addressEntity = AddressEntity(
      primaryBorrowerAddressId: 1,
      primaryBorrowerAddressType: "home",
      addressLine1: "206-jainagar",
      addressLine2: "patna",
      addressLine3: '',
      city: "uttar pradesh",
      state: "azamgarh",
      isAddressValid: true,
    );
    listAddress.add(addressEntity);

    addressEntity = AddressEntity(
      primaryBorrowerAddressId: 1,
      primaryBorrowerAddressType: "Primary address",
      addressLine1: "206-patna",
      addressLine2: "raipur",
      addressLine3: 'jp nagar',
      city: "uttar pradesh",
      state: "azamgarh",
      isAddressValid: true,
    );
    listAddress.add(addressEntity);

    addressEntity = AddressEntity(
      primaryBorrowerAddressId: 1,
      primaryBorrowerAddressType: "Office address",
      addressLine1: "206-mangolia",
      addressLine2: "jp nagar",
      addressLine3: 'raj',
      city: "agara",
      state: "uttar pradesh",
      isAddressValid: true,
    );
    listAddress.add(addressEntity);

    return listAddress;
  }

  Widget buildAddressWidget({String? contactAddressText}) {
    return ContactAddressWidget(
      contactAddressText: contactAddressText,
      onTapAddAddress: () {},
      addressEntity: getAddressEntityList(),
      onSelectedContactAddress: (valus) {},
    );
  }

  testWidgets("Contact Address View", (WidgetTester tester) async {
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: buildAddressWidget(),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(ContactAddressWidget), findsOneWidget);
  });

  testWidgets("Contact Address View on  Tap",
      (WidgetTester tester) async {
    // final TestableWidgetWrapper widget = TestableWidgetWrapper(
    //   childWidget: buildAddressWidget(),
    // );
    // await tester.pumpWidget(widget);
    // await tester.binding.setSurfaceSize(Size(1064, 768));
    // var bottomSheet =find.byKey( Key("bottomSheet_contact_address_widget"));
    // await tester.drag(bottomSheet, const Offset(0.0, 150.0));
    // //await tester.pumpAndSettle();
    // //await tester.pump();
    // await tester.pumpAndSettle(Duration(seconds: 2));
    // expect(find.byType(ContactAddressListWidget), findsWidgets);

       // final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
        int buildCount = 0;
        await tester.pumpWidget(MaterialApp(
          home: Scaffold(
            //key: scaffoldKey,
            body: TestableWidgetWrapper(childWidget: buildAddressWidget()),
          ),
        ));
        await tester.pump();
        expect(buildCount, 0);
        var bottomSheet =find.byKey( Key("bottomSheet_contact_address_widget"));
        expect(bottomSheet, findsOneWidget);
        var showBottomSheet= find.byKey( Key("ContactAddressListWidget"));

        // scaffoldKey.currentState!.showBottomSheet((BuildContext context) {
        //   buildCount++;
        //   return  SizedBox(
        //     height: 200.0,
        //     child: TestableWidgetWrapper(
        //       childWidget: ContactAddressListWidget(listAddressEntity: [],
        //
        //       ),
        //     ),
        //   );
        // },
        //   enableDrag: true,
        // );
        //  await tester.pumpAndSettle();
        //  expect(buildCount, 1);
        //expect(bottomSheet, findsOneWidget);
        // // Tap on bottom sheet should not trigger a rebuild.
         await tester.tap(bottomSheet);
         await tester.pumpAndSettle();
        // expect(buildCount, 1);
        expect(ContactAddressListWidget, findsWidgets);


  });
}
////
