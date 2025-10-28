import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";

import "../../../../../../../accounts/account_details/domain/entities/payment_history_entity.dart";
import "../../../../../../../accounts/account_details/presentation/ui/components/no_data_found_widget.dart";
import "sme_payment_history_list_item_widget.dart";

class SmePaymentHistoryListWidget extends StatelessWidget {
  final PaymentHistoryEntity? paymentHistoryEntity;

  SmePaymentHistoryListWidget({
    super.key,
    required this.paymentHistoryEntity,
  });

  @override
  Widget build(BuildContext context) {
    return (paymentHistoryEntity?.payments?.length ?? 0) != 0
        ? ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: paymentHistoryEntity?.payments?.length ?? 0,
            itemBuilder: (context, index) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SmePaymentHistoryListItemWidget(
                    paymentHistoryEntity: paymentHistoryEntity!,
                    itemEntity: paymentHistoryEntity!.payments![index],
                  ),
                  const SizedBox(
                    height: Constants.kPadding16,
                  )
                ],
              );
            },
          )
        : NoDataFoundWidget();
  }
}
