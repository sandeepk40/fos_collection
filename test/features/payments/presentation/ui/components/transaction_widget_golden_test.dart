import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "package:fos_collection/features/payment/presentation/ui/components/transaction_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;
  List<TransactionType>? transactionList = [TransactionType(kInstallmentAmount, 0, "")];
  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Record PTP transaction Component",
    (tester) async {
      builder
        ..addScenario(
            "transaction component ",
            SizedBox(
              height: 420,
              width: 300,
              child: TransactionWidget(
                  accountType: kAutofin,
                  transactionList: transactionList,
                  onValueChanged: (){},
                  onDeletePressed: (val){},
                  onAddPressed: (val){}),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "fc_transaction_component_golden_test");
    },
  );
}
