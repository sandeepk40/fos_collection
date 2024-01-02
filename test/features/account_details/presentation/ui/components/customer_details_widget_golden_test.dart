import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter/src/widgets/basic.dart";
import "package:flutter/src/widgets/container.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_action_item_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import 'package:fos_collection/core/entity/contact_number_entity.dart';
import "package:fos_collection/features/accounts/account_details/domain/entities/customer_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/contact_action_item_widget.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/customer_details_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;
  final deviceBuilder = DeviceBuilder()
    ..overrideDevicesForAllScenarios(devices: [
      Device.phone,
      Device.iphone11,
    ]);

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 0.5)},
  );

  AccountDetailsEntity getCustomerDetails(
      {bool isSingleContact = false, bool isAltContactOnly = false}) {
    CustomerDetailsEntity customerDetails = CustomerDetailsEntity(
      firstName: "Sachin",
      clusterId: "CI001",
      lastName: "Saxena",
      middleName: "",
      photo: "",
      contactActionItemModelList: [
        ContactActionItemEntity(
            contactActionItemType: ContactActionItemType.call,
            iconData: FOSIcons.phone_icon,
            label: "Call")
      ],
    );
    BorrowerDetailsEntity borrowerDetailsEntity;
    List<ContactNumberEntity> numbers = [];
    if (!isAltContactOnly) {
      numbers.add(
          ContactNumberEntity(phoneNumber: "9999999999", type: kPrimaryNumber));
    }
    if (!isSingleContact) {
      numbers.add(ContactNumberEntity(
          phoneNumber: "8888888888", type: kAlternateNumber));
    }
    borrowerDetailsEntity = BorrowerDetailsEntity(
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

    customerDetails = customerDetails.copyWith(
        contactActionItemModelList: customerDetails.getContactActionItems());
    AccountDetailsEntity entity = AccountDetailsEntity(
        customerDetailsEntity: customerDetails,
        borrowerDetailsEntity: borrowerDetailsEntity);

    entity = entity.copyWith(
        borrowerCoBorrowerTabs: entity.getBorrowerCoBorrowerTabs(),
        accordionsEntity: entity.getAccordions());
    return entity;
  }
//TODO: need to check an make it test cases pass
  // testGoldens(
  //   "Customer Details",
  //   (tester) async {
  //     builder.addScenario(
  //       "Customer details Card",
  //       Container(
  //         padding: const EdgeInsets.all(24),
  //         child: CustomerDetailsWidget(
  //           accountDetailsEntity: getCustomerDetails(),
  //           hpaNumber: "LOREM123456354",
  //         ),
  //       ),
  //     );
  //     await tester.pumpWidgetBuilder(builder.build(),
  //         wrapper: materialAppWrapper(
  //           theme: AppTheme.lightTheme,
  //         ));
  //
  //     deviceBuilder
  //       ..addScenario(
  //           widget: Container(
  //             padding: const EdgeInsets.all(24),
  //             child: CustomerDetailsWidget(
  //               accountDetailsEntity: getCustomerDetails(isSingleContact: true),
  //               hpaNumber: "LOREM123456354",
  //             ),
  //           ),
  //           name:
  //               "Customer details Card onTap Call ActionItem and single contact",
  //           onCreate: (scenarioWidgetKey) async {
  //             final finder = find.descendant(
  //                 of: find.byKey(scenarioWidgetKey),
  //                 matching: find.byType(ContactActionItemWidget),
  //                 skipOffstage: true);
  //             expect(finder, findsWidgets);
  //             await tester.tap(finder.first, warnIfMissed: false);
  //           })
  //       ..addScenario(
  //           widget: Container(
  //             padding: const EdgeInsets.all(24),
  //             child: CustomerDetailsWidget(
  //               accountDetailsEntity:
  //                   getCustomerDetails(isAltContactOnly: true),
  //               hpaNumber: "LOREM123456354",
  //             ),
  //           ),
  //           name:
  //               "Customer details Card onTap Call ActionItem and single alt contact only",
  //           onCreate: (scenarioWidgetKey) async {
  //             final finder = find.descendant(
  //                 of: find.byKey(scenarioWidgetKey),
  //                 matching: find.byType(ContactActionItemWidget),
  //                 skipOffstage: true);
  //             expect(finder, findsWidgets);
  //             await tester.tap(finder.first, warnIfMissed: false);
  //           })
  //       ..addScenario(
  //           widget: Container(
  //             padding: const EdgeInsets.all(24),
  //             child: CustomerDetailsWidget(
  //               accountDetailsEntity:
  //                   getCustomerDetails(isSingleContact: false),
  //               hpaNumber: "LOREM123456354",
  //             ),
  //           ),
  //           name:
  //               "Customer details Card onTap Call ActionItem and multiple contact",
  //           onCreate: (scenarioWidgetKey) async {
  //             final finder = find.descendant(
  //                 of: find.byKey(scenarioWidgetKey),
  //                 matching: find.byType(ContactActionItemWidget),
  //                 skipOffstage: true);
  //             expect(finder, findsWidgets);
  //             await tester.tap(finder.first, warnIfMissed: false);
  //           });
  //
  //     await tester.pumpDeviceBuilder(deviceBuilder);
  //
  //     await screenMatchesGolden(tester, "customer_details_golden_test");
  //   },
  // );
}
