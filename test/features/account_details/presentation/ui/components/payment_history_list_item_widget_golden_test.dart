import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/bloc/account_details_bloc.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/payment_history_list_item_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../bloc/account_details_bloc_test.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 3, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Payment History List Item Widget Golden Test",
    (tester) async {
      builder
        ..addScenario(
            "Payment History List Item with showPrintReceipt true",
            BlocProvider<AccountDetailsBloc>(
              create: (BuildContext context) => AccountDetailsBloc(
                  userInfoRepo: MockUserInfoRepository(),
                  resendReceiptRepo: MockResendReceiptRepository(),
                  paymentHistoryRepo: MockPaymentHistoryRepository(),
                  onlineCallRepo: MockOnlineCallRepository(),
                  accountDetailsRepo: MockAccountDetailsRepository(),
                  callStatusRepository: MockCallStatusRepository()),
              child: PaymentHistoryListItemWidget(
                itemEntity: PaymentHistoryItemEntity(
                    paymentDate: "2023-03-02",
                    amount: 1000.00,
                    receiptNo: "120343",
                    paymentMode: "Cash",
                    mobileNo: "123655467547"),
                showPrintReceipt: true,
              ),
            ))
        ..addScenario(
            "Payment History List Item with showPrintReceipt false",
            BlocProvider<AccountDetailsBloc>(
              create: (BuildContext context) => AccountDetailsBloc(
                  userInfoRepo: MockUserInfoRepository(),
                  resendReceiptRepo: MockResendReceiptRepository(),
                  paymentHistoryRepo: MockPaymentHistoryRepository(),
                  onlineCallRepo: MockOnlineCallRepository(),
                  accountDetailsRepo: MockAccountDetailsRepository(),
                  callStatusRepository: MockCallStatusRepository()),
              child: PaymentHistoryListItemWidget(
                itemEntity: PaymentHistoryItemEntity(
                    paymentDate: "2023-04-02",
                    amount: 1000.00,
                    receiptNo: "120343",
                    paymentMode: "Cash",
                    mobileNo: "123655467547"),
                showPrintReceipt: false,
              ),
            ))
        ..addScenario(
            "Payment History List Item with showPrintReceipt true and Resend Receipt true",
            BlocProvider<AccountDetailsBloc>(
              create: (BuildContext context) => AccountDetailsBloc(
                  userInfoRepo: MockUserInfoRepository(),
                  resendReceiptRepo: MockResendReceiptRepository(),
                  paymentHistoryRepo: MockPaymentHistoryRepository(),
                  onlineCallRepo: MockOnlineCallRepository(),
                  accountDetailsRepo: MockAccountDetailsRepository(),
                  callStatusRepository: MockCallStatusRepository()),
              child: PaymentHistoryListItemWidget(
                itemEntity: PaymentHistoryItemEntity(
                    paymentDate: "2023-12-02",
                    amount: 1000.00,
                    receiptNo: "120343",
                    paymentMode: "Cash",
                    mobileNo: "123655467547"),
                showPrintReceipt: true,
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "payment_history_list_item_widget_golden_test");
    },
  );
}
