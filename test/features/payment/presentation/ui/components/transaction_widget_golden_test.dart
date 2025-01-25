import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:fos_collection/features/common/user/user_info_imports.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "package:fos_collection/features/payment/presentation/ui/components/transaction_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  MasterConfig.paymentDropdown.autoFinTransactionList = [
    NestedConfigDropdown(value: "Installment amount"),
    NestedConfigDropdown(value: "AIC"),
    NestedConfigDropdown(value: "Legal charges"),
    NestedConfigDropdown(value: "Cheque return charges"),
    NestedConfigDropdown(value: "Vehicle release charges"),
    NestedConfigDropdown(value: "Insurance", children: [
      NestedConfigDropdown(value: "MLS"),
      NestedConfigDropdown(value: "MAS"),
      NestedConfigDropdown(value: "Motor"),
    ]),
    NestedConfigDropdown(value: "Travel debt"),
  ];
  MasterConfig.paymentDropdown.finOneTransactionList = [
    NestedConfigDropdown(value: "Total overdue amount"),
    NestedConfigDropdown(value: "Insurance", children: [
      NestedConfigDropdown(value: "MLS"),
      NestedConfigDropdown(value: "MAS"),
      NestedConfigDropdown(value: "Motor"),
    ]),
    NestedConfigDropdown(value: "Travel debt"),
  ];

  late GoldenBuilder builder;
  List<TransactionTypeData>? transactionList = [
    TransactionTypeData(name: kInstallmentAmount, value: 0, code: 1)
  ];
  List<TransactionTypeData>? multiTransactionList = [
    TransactionTypeData(name: kInstallmentAmount, value: 0, code: 1),
    TransactionTypeData(name: kInstallmentAmount, value: 0, code: 1)
  ];

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 0.5)},
  );

  testGoldens(
    "Record PTP transaction Component",
    (tester) async {
      builder
        ..addScenario(
            "transaction component single transaction",
            SizedBox(
              height: 420,
              width: 300,
              child: TransactionWidget(
                isAddButtonVisible: false,
                userInfoEntity: UserInfoEntity(
                  userType: UserType.ldl,
                ),
                accountType: kAutofin,
                transactionList: transactionList,
                onValueChanged: () {},
                list: [],
                finOneList: [],
                onDeletePressed: (val) {},
                onAddPressed: (val) {},
                subDispostion: "",
                recordPtpEntity: null,
                dueFinonetransactionList: [],
              ),
            ))
        ..addScenario(
            "transaction component multi-transaction",
            SizedBox(
              height: 420,
              width: 300,
              child: TransactionWidget(
              
                isAddButtonVisible: true,
                userInfoEntity: UserInfoEntity(
                  userType: UserType.ldl,
                ),
                recordPtpEntity: null,
                list: [],
                finOneList: [],
                accountType: kAutofin,
                transactionList: multiTransactionList,
                onValueChanged: () {},
                onDeletePressed: (val) {},
                onAddPressed: (val) {},
                subDispostion: "",
                dueFinonetransactionList: [],
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "fc_transaction_component_golden_test");
    },
  );
}
