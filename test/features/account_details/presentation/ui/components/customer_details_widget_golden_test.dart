import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter/src/widgets/basic.dart";
import "package:flutter/src/widgets/container.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_action_item_entity.dart";
import "package:fos_collection/features/account_details/domain/entities/customer_details_entity.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/customer_details_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";


void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 0.5)},
  );
  AccountDetailsEntity getCustomerDetails() {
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

    customerDetails = customerDetails.copyWith(
        contactActionItemModelList: customerDetails.getContactActionItems());
    AccountDetailsEntity entity =
        AccountDetailsEntity(customerDetailsEntity: customerDetails);

    entity = entity.copyWith(
        borrowerCoBorrowerTabs: entity.getBorrowerCoBorrowerTabs(),
        accordionsEntity: entity.getAccordions());
    return entity;
  }

  testGoldens(
    "Customer Details",
    (tester) async {
      builder.addScenario(
        "Customer details Card",
        Container(
          padding: const EdgeInsets.all(24),
          child: CustomerDetailsWidget(
            accountDetailsEntity: getCustomerDetails(),
            hpaNumber: "LOREM123456354",
          ),
        ),
      );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await tester.runAsync(() async {
      //   performActionOnClick(ContactActionItemType.call,,
      //       getCustomerDetails());
      //   await tester.pump();
      // });
      await screenMatchesGolden(tester, "customer_details_golden_test");
    },
  );
}
