import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/date_time_helper.dart";
import "../../../../common/components/deposition_card_widget.dart";
import "../../../domain/entities/unbatched_payment_entity.dart";

class ReceiptErrorGroupWidget extends StatelessWidget {
  final String paymentModeLabel;
  final List<ReceiptDataEntity>? receiptDataEntityList;
  final Function onViewReceiptClick;
  const ReceiptErrorGroupWidget(
      {super.key,
      required this.paymentModeLabel,
      required this.receiptDataEntityList,
      required this.onViewReceiptClick});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
              left: Constants.kPadding16,
              right: Constants.kPadding16,
              bottom: Constants.kPadding20),
          child: Text(
              "$paymentModeLabel ${context.dispositionAndDepositionLocalization.receiptsText.toLowerCase()}",
              style: Theme.of(context).textTheme.displayMedium),
        ),
        ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: receiptDataEntityList?.length,
            padding: EdgeInsets.zero,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(
                    left: Constants.kPadding16,
                    right: Constants.kPadding16,
                    bottom: Constants.kPadding16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DepositionCardWidget(
                        receiptDataEntity: receiptDataEntityList?[index], onViewReceiptClick: onViewReceiptClick,),
                    Padding(
                      padding: const EdgeInsets.only(
                          top: Constants.kPadding8, left: Constants.kPadding16),
                      child: Text(
                          "${context.dispositionAndDepositionLocalization.reportedOnText} ${DateTimeHelper.changeDateFormat(receiptDataEntityList?[index].errorReportedDate ?? "")}",
                          style: Theme.of(context).textTheme.bodySmall),
                    )
                  ],
                ),
              );
            })
      ],
    );
  }
}
