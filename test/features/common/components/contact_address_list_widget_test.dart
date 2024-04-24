// import "package:flutter/material.dart";
// import "package:flutter_test/flutter_test.dart";
// import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
// import "package:fos_collection/features/common/components/contact_address_list_widget.dart";
//
// import "../testable_widget_wrapper.dart";
//
// void main() {
//
//
//   List<AddressEntity> getAddressEntityList() {
//     List<AddressEntity> listAddress = [];
//
//     AddressEntity addressEntity;
//     addressEntity = AddressEntity(
//       primaryBorrowerAddressId: 1,
//       primaryBorrowerAddressType: "home",
//       addressLine1: "206-jainagar",
//       addressLine2: "patna",
//       addressLine3: '',
//       city: "uttar pradesh",
//       state: "azamgarh",
//       isAddressValid: true,
//     );
//     listAddress.add(addressEntity);
//
//     addressEntity = AddressEntity(
//       primaryBorrowerAddressId: 1,
//       primaryBorrowerAddressType: "Primary address",
//       addressLine1: "206-patna",
//       addressLine2: "raipur",
//       addressLine3: 'jp nagar',
//       city: "uttar pradesh",
//       state: "azamgarh",
//       isAddressValid: true,
//     );
//     listAddress.add(addressEntity);
//
//     return listAddress;
//   }
//
//   Widget buildAddressListWidget({List<AddressEntity>? listAddressEntity}) {
//     return ContactAddressListWidget(
//       listAddressEntity: listAddressEntity,
//       onTapAddressItem: (selectedIndex) {},
//       onTapAddAddress: () {},
//     );
//   }
//
//   testWidgets("Contact Address List View", (WidgetTester tester) async {
//     final TestableWidgetWrapper widget = TestableWidgetWrapper(
//       childWidget: buildAddressListWidget(listAddressEntity: getAddressEntityList()),
//     );
//     await tester.pumpWidget(widget);
//     await tester.binding.setSurfaceSize(Size(1064, 768));
//     await tester.pumpAndSettle();
//     expect(find.byType(ContactAddressListWidget), findsOneWidget);
//   });
//
//   testWidgets("Contact Address List View on  Tap",
//           (WidgetTester tester) async {
//         final TestableWidgetWrapper widget = TestableWidgetWrapper(
//           childWidget: buildAddressListWidget(listAddressEntity: getAddressEntityList()),
//         );
//         await tester.pumpWidget(widget);
//         await tester.binding.setSurfaceSize(Size(1064, 768));
//         await tester.tap(find.byKey( Key("ContactAddressListWidget")));
//         await tester.pumpAndSettle();
//         expect(find.byType(ContactAddressListWidget), findsOneWidget);
//       });
// }
