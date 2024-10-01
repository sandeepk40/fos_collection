import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../domain/entities/payment_history_entity.dart";
import "payment_history_list_item_widget.dart";

class PaymentHistoryListWidget extends StatelessWidget {
  final PaymentHistoryEntity? paymentHistoryEntity;
  final Function(PaymentHistoryItemEntity, PaymentHistoryEntity) printData;

  PaymentHistoryListWidget(
      {super.key, required this.paymentHistoryEntity, required this.printData});

  @override
  Widget build(BuildContext context) {
    return paymentHistoryEntity != null
        ? ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: paymentHistoryEntity?.payments?.length ?? 0,
            itemBuilder: (context, index) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  PaymentHistoryListItemWidget(
                    paymentHistoryEntity: paymentHistoryEntity!,
                    itemEntity: paymentHistoryEntity!.payments![index],
                    showPrintReceipt:
                        index < kMaxTransactionsToShowPrintReceipt,
                    printData: printData,
                  ),
                  const SizedBox(
                    height: Constants.kPadding16,
                  )
                ],
              );
            },
          )
        : SizedBox();
  }
}
