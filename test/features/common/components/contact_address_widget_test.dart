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
      addressLine3: "",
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
      addressLine3: "jp nagar",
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
      addressLine3: "raj",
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

  testWidgets("Contact Address View on  Tap", (WidgetTester tester) async {
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: buildAddressWidget(),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    var bottomSheet = find.byKey(Key("bottomSheet_contact_address_widget"));

    expect(bottomSheet, findsWidgets);

    GestureDetector? inkWellButton() => find
        .byKey(Key("k_bottom_sheet_contact_gesture_detect"))
        .evaluate()
        .first
        .widget as GestureDetector;
    inkWellButton()?.onTap!();

    await tester.pumpAndSettle();

    expect(find.byType(ContactAddressListWidget), findsWidgets);
    var addAddress = find.byKey(Key("on_tap_add_address")).first;
    await tester.tap(addAddress);
    await tester.pumpAndSettle();

    expect(find.byType(ContactAddressListWidget), findsNothing);
  });
}
////
