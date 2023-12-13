import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_number_entity.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/borrower_contact_widget.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/custom_button.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;
  final deviceBuilder = DeviceBuilder()
    ..overrideDevicesForAllScenarios(devices: [
      Device.phone,
      Device.iphone11,
    ]);
  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  List<ContactNumberEntity> numbers = [];
  numbers.add(
      ContactNumberEntity(phoneNumber: "9999999999", type: kPrimaryNumber));
  numbers.add(
      ContactNumberEntity(phoneNumber: "8888888888", type: kAlternateNumber));
  var entity = BorrowerDetailsEntity(
      isIndividual: true,
      firstName: "",
      middleName: "",
      lastName: "",
      fatherName: "",
      mobileNumber: "",
      altMobileNumber: "",
      currentAddress: ContactAddressEntity(
          addressLine1: "", addressLine2: "", city: "", state: ""),
      permanentAddress: ContactAddressEntity(
          addressLine1: "", addressLine2: "", city: "", state: ""),
      officeAddress: ContactAddressEntity(
          addressLine1: "", addressLine2: "", city: "", state: ""),
      segment: "",
      segmentSubType: "",
      contactNumbers: numbers);

  //TODO: need to check an make it test cases pass
  // testGoldens(
  //   "Bottom Sheet for Multiple contacts",
  //   (tester) async {
  //     builder
  //       ..addScenario(
  //         "Bottom Sheet for Multiple contacts",
  //         Container(
  //           width: 450,
  //           height: 500,
  //           child: BorrowerContactWidget(entity, ContactActionItemType.call),
  //         ),
  //       );
  //     await tester.pumpWidgetBuilder(builder.build(),
  //         wrapper: materialAppWrapper(
  //           theme: AppTheme.lightTheme,
  //         ));
  //
  //     deviceBuilder
  //       ..addScenario(
  //           widget: Container(
  //             width: 450,
  //             height: 500,
  //             child: BorrowerContactWidget(entity, ContactActionItemType.call),
  //           ),
  //           name: "Bottom Sheet for radio button onTap mobile number",
  //           onCreate: (scenarioWidgetKey) async {
  //             final finder = find.descendant(
  //                 of: find.byKey(scenarioWidgetKey),
  //                 matching: find.byType(Radio<String>));
  //             await tester.tap(finder.first);
  //             await tester.pump();
  //             expect(finder, findsWidgets);
  //           })
  //       ..addScenario(
  //           widget: Container(
  //             width: 450,
  //             height: 500,
  //             child: BorrowerContactWidget(entity, ContactActionItemType.call),
  //           ),
  //           name: "Bottom Sheet for radio button onTap alternate mobile number",
  //           onCreate: (scenarioWidgetKey) async {
  //             final finder = find.descendant(
  //                 of: find.byKey(scenarioWidgetKey),
  //                 matching: find.byType(Radio<String>));
  //             await tester.tap(finder.last);
  //             await tester.pump();
  //             expect(finder, findsWidgets);
  //           })
  //       ..addScenario(
  //           widget: Container(
  //             width: 450,
  //             height: 500,
  //             child: BorrowerContactWidget(entity, ContactActionItemType.call),
  //           ),
  //           name: "Bottom Sheet for Multiple contacts onTap",
  //           onCreate: (scenarioWidgetKey) async {
  //             final finder = find.descendant(
  //                 of: find.byKey(scenarioWidgetKey),
  //                 matching: find.byType(Radio<String>));
  //             await tester.tap(finder.first);
  //             await tester.pump();
  //
  //             final finder1 = find.descendant(
  //                 of: find.byKey(scenarioWidgetKey),
  //                 matching: find.byType(CustomButton),
  //                 skipOffstage: true);
  //             await tester.tap(finder1);
  //             expect(finder1, findsOneWidget);
  //             expect(finder, findsWidgets);
  //           });
  //
  //     await tester.pumpDeviceBuilder(deviceBuilder);
  //
  //     await screenMatchesGolden(tester, "bottomsheet_multiple_contacts_golden");
  //   },
  // );
}
