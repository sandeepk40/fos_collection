import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/common/components/contact_address_list_widget.dart";
import "package:fos_collection/features/common/components/contact_address_widget.dart";

import "../testable_widget_wrapper.dart";

void main() {
  List<AddressEntity> getAddressEntityList() {
    List<AddressEntity>? listAddress = [];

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
    return ContactAddressListWidget(listAddressEntity: getAddressEntityList(),

    );
  }

  testWidgets("Contact Address List View", (WidgetTester tester) async {
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: Scaffold(body: buildAddressWidget(),),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(ContactAddressListWidget), findsWidgets);
  });

  testWidgets("Contact Address View on  Tap close icon",
          (WidgetTester tester) async {
            final TestableWidgetWrapper widget = TestableWidgetWrapper(
              childWidget: Scaffold(body: buildAddressWidget(),),
            );
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        var closeButton =find.byIcon(FOSIcons.close);
        await tester.tap(closeButton);

        await tester.pumpAndSettle();
        expect(find.byType(ContactAddressListWidget), findsNothing);

        // var bottomSheet =find.byKey( Key("bottomSheet_contact_address_widget"));
        //
        //
        // expect(bottomSheet, findsWidgets);
        //
        // GestureDetector? inkWellButton() =>
        //     find.byKey(Key("k_bottom_sheet_contact_gesture_detect")).evaluate().first.widget
        //     as GestureDetector;
        // inkWellButton()?.onTap!();
        //
        // await tester.pumpAndSettle();
        //
        // expect(find.byType(ContactAddressListWidget), findsWidgets);



      });

  testWidgets("Contact Address View on  Tap close plus icon",
          (WidgetTester tester) async {
            final TestableWidgetWrapper widget = TestableWidgetWrapper(
              childWidget: Scaffold(body: buildAddressWidget(),),
            );
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        var plusButton =find.byIcon(FOSIcons.plus_icon);
        await tester.tap(plusButton);

        await tester.pumpAndSettle  ();
        expect(find.byType(ContactAddressListWidget), findsWidgets);


      });
  testWidgets("Contact Address View on  Tap Address Details",
          (WidgetTester tester) async {
            final TestableWidgetWrapper widget = TestableWidgetWrapper(
              childWidget: Scaffold(body: buildAddressWidget(),),
            );
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        var plusButton =find.byIcon( FOSIcons.place_black_24dp).first;
        await tester.tap(plusButton);

        await tester.pumpAndSettle  ();
        expect(find.byType(ContactAddressListWidget), findsNothing);


      });

  testWidgets("Contact Address View on  Tap add address",
          (WidgetTester tester) async {
            final TestableWidgetWrapper widget = TestableWidgetWrapper(
              childWidget: Scaffold(body: buildAddressWidget(),),
            );
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        //var plusButton =find.byKey(Key("on_tap_add_address"));
            GestureDetector? inkWellButton() =>
                find.byKey(Key("on_tap_add_address")).evaluate().first.widget
                as GestureDetector;
            inkWellButton()?.onTap!();
        //await tester.tap(plusButton);

        await tester.pumpAndSettle  ();
        expect(find.byType(ContactAddressListWidget), findsNothing);


      });
  testWidgets("Contact Address View on  Tap add address",
          (WidgetTester tester) async {
            final TestableWidgetWrapper widget = TestableWidgetWrapper(
              childWidget: Scaffold(body: buildAddressWidget(),),
            );
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        var plusButton =find.byKey(Key("on_Tap_Add_Address"));

        await tester.tap(plusButton);

        await tester.pumpAndSettle  ();
        expect(find.byType(ContactAddressListWidget), findsWidgets);


      });
}
////
