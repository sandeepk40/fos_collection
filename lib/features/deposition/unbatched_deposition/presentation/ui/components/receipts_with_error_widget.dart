import "package:flutter/material.dart";
import "../../../../../../core/extensions/enum_extensions.dart";
import "receipt_error_group_widget.dart";

import "../../../domain/entities/unbatched_payment_entity.dart";

class ReceiptsWithErrorWidget extends StatelessWidget {
  const ReceiptsWithErrorWidget({
    super.key,
    required this.unBatchedPaymentListEntity,
    required this.onViewReceiptClick,
  });

  final UnBatchedPaymentTypeEntity? unBatchedPaymentListEntity;
  final Function onViewReceiptClick;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        shrinkWrap: true,
        itemCount: unBatchedPaymentListEntity?.receiptsWithError?.keys.length,
        padding: EdgeInsets.zero,
        itemBuilder: (context, index) {
          return ReceiptErrorGroupWidget(
              paymentModeLabel: unBatchedPaymentListEntity
                      ?.receiptsWithError?.keys
                      .toList()[index]
                      .name
                      .capitalize() ??
                  "",
              receiptDataEntityList: unBatchedPaymentListEntity
                  ?.receiptsWithError?.values
                  .toList()[index],
              onViewReceiptClick: onViewReceiptClick);
        });
  }
}
