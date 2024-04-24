import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/nach/domain/entities/select_bank_account_entity.dart";
import "package:fos_collection/features/nach/presentation/ui/components/bank_account_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;
  SelectBankAccountEntity selectBankAccountEntityActive =
      SelectBankAccountEntity(
          accountStatus: "Active",
          bankName: "HDFC",
          ifscCode: "HDFC000789",
          customerType: "Borrower",
          accountType: "Savings",
          accountHolderName: "Test Account",
          accountNumber: "1234567890123456",
          nameMatchedPercent: "",
          isRegistered: true,
          bankAccountDetailsId: 0,
          updatedAtContract: false);

  SelectBankAccountEntity selectBankAccountEntityInActive =
      SelectBankAccountEntity(
          accountStatus: "Inactive",
          bankName: "HDFC",
          ifscCode: "HDFC000789",
          customerType: "Borrower",
          accountType: "Savings",
          accountHolderName: "Test Account",
          accountNumber: "1234567890123456",
          nameMatchedPercent: "",
          isRegistered: false,
          bankAccountDetailsId: 0,
          updatedAtContract: true);
  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1);
    },
  );

  testGoldens(
    "Bank account Widget",
    (tester) async {
      builder
        ..addScenario(
            "Bank Account",
            SizedBox(
              height: 180,
              child: BankAccountWidget(
                selectedAccount: "1234567890123456",
                selectBankAccount: (value) {},
                selectBankAccountEntity: selectBankAccountEntityActive,
              ),
            ))
        ..addScenario(
            "Bank Account",
            SizedBox(
              height: 180,
              child: BankAccountWidget(
                selectedAccount: "",
                selectBankAccount: (value) {},
                selectBankAccountEntity: selectBankAccountEntityInActive,
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "bank_account_widget_golden");
    },
  );
}
