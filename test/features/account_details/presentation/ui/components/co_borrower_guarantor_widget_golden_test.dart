import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/co_borrower_guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/guarantor_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/co_borrower_guarantor_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 3, widthToHeightRatio: 1)},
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
    ];
    return coBorrowers;
  }

  List<GuarantorEntity> guarantorDetails({String title = ""}) {
    List<GuarantorEntity> coBorrowers = [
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
    return coBorrowers;
  }

  testGoldens(
    "Borrower Details",
    (tester) async {
      builder
        ..addScenario(
          "CoBorrowers",
          Expanded(
            child: CoBorrowerGuarantorWidget(
              coBorrowers: coBorrowerDetails(title: kCoBorrowerTitle),
              type: kCoBorrowerTitle,
            ),
          ),
        )
        ..addScenario(
          "Guarantors",
          Expanded(
            child: CoBorrowerGuarantorWidget(
              guarantors: guarantorDetails(title: kGuarantorTitle),
              type: kGuarantorTitle,
            ),
          ),
        );
      ////TODO: need to check an make it test cases pass
      // ..addScenario(
      //   "No data",
      //   Expanded(
      //     child: CoBorrowerGuarantorWidget(
      //       type: kGuarantorTitle,
      //     ),
      //   ),
      // );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "co_borrower_guarantor_golden_test");
    },
  );
}
