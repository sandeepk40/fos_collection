import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/payment_history_list_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../bloc/account_details_bloc_test.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  AccountDetailsEntity entity = AccountDetailsEntity(
      paymentHistoryEntity: PaymentHistoryEntity(
          currentNACHMandateStatus: "Inactive",
          lastReceiptIssuedMobileNo: "123655467547",
          payments: [
        PaymentHistoryItemEntity(
            paymentDate: "2023-03-02",
            amount: 1000.00,
            receiptNo: "120343",
            paymentMode: "Cash",
            mobileNo: "123655467547"),
        PaymentHistoryItemEntity(
            paymentDate: "2023-04-02",
            amount: 1500.00,
            receiptNo: "355650343",
            paymentMode: "Cash",
            mobileNo: "054876467547")
      ]));

  testGoldens(
    "Payment History",
    (tester) async {
      builder.addScenario(
          "Payment History List",
          BlocProvider<AccountDetailsBloc>(
            create: (BuildContext context) => AccountDetailsBloc(
                userInfoRepo: MockUserInfoRepository(),
                resendReceiptRepo: MockResendReceiptRepository(),
                paymentHistoryRepo: MockPaymentHistoryRepository(),
                onlineCallRepo: MockOnlineCallRepository(),
                accountDetailsRepo: MockAccountDetailsRepository(),
                callStatusRepository: MockCallStatusRepository()),
            child: PaymentHistoryListWidget(
                paymentHistoryEntity: entity.paymentHistoryEntity),
          ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "payment_history_list_widget_golden_test");
    },
  );
}
