import "dart:collection";
import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/borrower_widget.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/table_widget.dart"
    as table_widget;
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  LinkedHashMap<String, List<table_widget.TableCell>>? borrowerDetails(
      {bool isIndividual = false}) {
    late BorrowerDetailsEntity entity;
    if (isIndividual) {
      entity = BorrowerDetailsEntity(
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
      entity = BorrowerDetailsEntity(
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
    return entity.borrowerDetails();
  }

  testGoldens(
    "Borrower Details",
    (tester) async {
      builder
        ..addScenario(
          "Individual",
          Expanded(
            child: BorrowerWidget(
                accountDetailsEntity: AccountDetailsEntity(),
                borrowerTableData: borrowerDetails(isIndividual: true),
                tableHeading: "Basic Profile"),
          ),
        )
        ..addScenario(
          "Non-Individual",
          Expanded(
            child: BorrowerWidget(
                accountDetailsEntity: AccountDetailsEntity(),
                borrowerTableData: borrowerDetails(),
                tableHeading: "Basic Profile"),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "borrower_golden_test");
    },
  );
}
