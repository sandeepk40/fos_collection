import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/account_details_accordions_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  AccountDetailsEntity getAccountDetails(
      {bool isIndividual = false, bool isExpanded = false}) {
    BorrowerDetailsEntity? borrwerEntity;
    if (isIndividual) {
      borrwerEntity = BorrowerDetailsEntity(
          borrowerTitle: "Basic Profile",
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
          segmentSubType: "");
    } else {
      borrwerEntity = BorrowerDetailsEntity(
        borrowerTitle: "Basic Profile",
        clusterId: "",
        entityName: "",
        constitution: "",
        registeredAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        businessAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        officePhoneNo: "",
        representativeName: "",
        representativeDesignation: "",
        representativeMobileNo: "",
        representativeEmailId: "",
      );
    }
    AccountDetailsEntity entity =
        AccountDetailsEntity(borrowerDetailsEntity: borrwerEntity);
    entity = entity.copyWith(
        borrowerCoBorrowerTabs: entity.getBorrowerCoBorrowerTabs(),
        accordionsEntity: entity.getAccordions());
    return entity;
  }

  testGoldens(
    "Account Details Accordions",
    (tester) async {
      builder
        ..addScenario(
            "Accordions List",
            Expanded(
                child: AccountDetailsAccordionsWidget(
              entity: getAccountDetails(),
              printData: (paymentHistoryItemEntity, paymentHistoryEntity) {},
              viewReceiptCallback: (paymentHistoryItemEntity) {},
              onPennyDropYesButtonTapped:
                  (PaymentHistoryEntity? paymentHistoryEntity) {},
            )))
        ..addScenario(
            "Borrower/CoBorrower/Guarantor",
            Expanded(
              child: AccountDetailsAccordionsWidget(
                entity: getAccountDetails(isExpanded: true),
                printData: (paymentHistoryItemEntity, paymentHistoryEntity) {},
                viewReceiptCallback: (paymentHistoryItemEntity) {},
                onPennyDropYesButtonTapped:
                    (PaymentHistoryEntity? paymentHistoryEntity) {},
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "account_details_accordions_golden_test");
    },
  );
}
