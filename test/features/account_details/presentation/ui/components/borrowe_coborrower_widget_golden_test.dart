import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/borrower_coborrower_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  List<CoBorrowerEntity> coBorrowerDetails({String title = ""}) {
    List<CoBorrowerEntity> coBorrowers = [
      CoBorrowerEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      CoBorrowerEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      CoBorrowerEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
    ];
    return coBorrowers;
  }

  List<GuarantorEntity> guarantorDetails({String title = ""}) {
    List<GuarantorEntity> guarantors = [
      GuarantorEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      GuarantorEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
      GuarantorEntity(
        title: title,
        firstName: "",
        middleName: "",
        lastName: "",
        mobileNumber: "",
        currentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
        permanentAddress: ContactAddressEntity(
            addressLine1: "", addressLine2: "", city: "", state: ""),
      ),
    ];
    return guarantors;
  }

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

    AccountDetailsEntity entity = AccountDetailsEntity(
        borrowerDetailsEntity: borrwerEntity,
        coBorrowerEntity: coBorrowerDetails(title: kCoBorrowerTitle),
        guarantorEntity: guarantorDetails(title: kGuarantorTitle));
    entity = entity.copyWith(
        borrowerCoBorrowerTabs: entity.getBorrowerCoBorrowerTabs(),
        accordionsEntity: entity.getAccordions());
    return entity;
  }

  testGoldens(
    "Borrower CoBorrower Guarantor",
    (tester) async {
      builder.addScenario(
          "Borrower/CoBorrower/Guarantor",
          SizedBox(
            height: 520,
            child: BorrowerCoBorrowerWidget(entity: getAccountDetails()),
          ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "borrower_co_borrower_golden_test");
    },
  );
}
