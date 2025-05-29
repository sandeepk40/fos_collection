import "package:flutter/src/widgets/basic.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/payment_history_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  AccountDetailsEntity entity = AccountDetailsEntity(
      paymentHistoryEntity: PaymentHistoryEntity(
          currentNACHMandateStatus: "Inactive",
          lastReceiptIssuedMobileNo: "9845634567",
          payments: [
        PaymentHistoryItemEntity(
            paymentDate: "2023-03-02 00:00:00",
            amount: 1000.00,
            receiptNo: "120343",
            paymentMode: "Cash",
            mobileNo: "123655467547"),
        PaymentHistoryItemEntity(
            paymentDate: "2023-04-02 00:00:00",
            amount: 1500.00,
            receiptNo: "355650343",
            paymentMode: "Cash",
            mobileNo: "054876467547")
      ]));

  PaymentHistoryEntity? getErrorState() {
    var paymentEntity = entity.paymentHistoryEntity;
    return paymentEntity?.copyWith(status: kFail);
  }

  testGoldens(
    "Payment History",
    (tester) async {
      builder
        ..addScenario(
            "Payment History Table",
            Expanded(
              child: PaymentHistoryWidget(
                  paymentHistoryEntity: entity.paymentHistoryEntity,
                  isOffline: false,
                  printData:
                      (paymentHistoryItemEntity, paymentHistoryEntity) {},
                  listContactAddresses: [],
                  viewReceiptCallback: (paymentHistoryItemEntity) {},
                  contractType: kAutofin),
            ))
        ..addScenario(
            "Payment History Error",
            SizedBox(
              height: 200,
              child: PaymentHistoryWidget(
                paymentHistoryEntity: getErrorState(),
                isOffline: false,
                contractType: kAutofin,
                printData: (paymentHistoryItemEntity, paymentHistoryEntity) {},
                listContactAddresses: [],
                viewReceiptCallback: (paymentHistoryItemEntity) {},
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "payment_history_widget_golden_test");
    },
  );
}
