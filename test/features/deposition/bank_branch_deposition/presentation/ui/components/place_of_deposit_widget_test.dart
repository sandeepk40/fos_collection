import "package:dls/assets/constants.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/components/bank_branch_deposition_key_value_widget.dart";
import "package:fos_collection/features/deposition/bank_branch_deposition/presentation/ui/components/place_of_deposit_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 2)},
  );

  BankBranchDepositionEntity bankBranchDepositionEntity =
      BankBranchDepositionEntity(
    payInSlipNo: "10000560120231221135119",
    paymentMode: "CASH",
    totalNoOfReceipts: 4,
    payInSlipAmount: 50000,
  );

  testGoldens(
    "Place of Deposit Radio Button Widget pay in slip detail",
    (tester) async {
      builder
        ..addScenario(
            "Pay in Slip Details",
            Container(
              margin: const EdgeInsets.all(Constants.kPadding20),
              decoration: BoxDecoration(
                color: AppColors.primaryWhite,
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 10.0,
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SizedBox(height: Constants.kSize20),
                  BankBranchDepositionKeyValueWidget(
                    kPayInSlipNumber,
                    bankBranchDepositionEntity.payInSlipNo,
                    bottomPadding: Constants.kPadding10,
                  ),
                  BankBranchDepositionKeyValueWidget(
                    kPayInSlipAmount,
                    "${bankBranchDepositionEntity.payInSlipAmount}",
                    bottomPadding: Constants.kPadding10,
                  ),
                  BankBranchDepositionKeyValueWidget(
                    kTotalNumberOfReceipts,
                    "${bankBranchDepositionEntity.totalNoOfReceipts}",
                    bottomPadding: Constants.kPadding10,
                  ),
                  BankBranchDepositionKeyValueWidget(
                    kMode,
                    bankBranchDepositionEntity.paymentMode,
                    bottomPadding: Constants.kPadding10,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(Constants.kPadding20),
                    child: Divider(
                        thickness: 1, color: AppColors.primaryLightGrey1),
                  ),
                  PlaceOfDepositWidget(
                    key: UniqueKey(),
                    title: kPlaceOfDeposit,
                    radioOptions:
                        bankBranchDepositionEntity?.getPlaceOfDepositList(),
                    selectedOption:
                        bankBranchDepositionEntity?.getSelectedPlaceOfDeposit(),
                    isEnabled:
                        bankBranchDepositionEntity?.isEnablePlaceOfDeposit(),
                  ),
                ],
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "place_of_deposit_widget_test");
    },
  );
}
