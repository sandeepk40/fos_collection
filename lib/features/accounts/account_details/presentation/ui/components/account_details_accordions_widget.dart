import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../domain/entities/payment_history_entity.dart";
import "accordion_item_widget.dart";
import "../../../domain/entities/account_details_entity.dart";

class AccountDetailsAccordionsWidget extends StatelessWidget {
  final AccountDetailsEntity entity;
  final List<ContactNumberEntity>? listContactNumber;
  final Function(PaymentHistoryItemEntity, PaymentHistoryEntity) printData;
  final Function(PaymentHistoryEntity? paymentHistoryEntity)
      onPennyDropYesButtonTapped;
  final Function(PaymentHistoryItemEntity) viewReceiptCallback;

  AccountDetailsAccordionsWidget(
      {super.key,
      required this.entity,
      required this.printData,
      this.listContactNumber,
      required this.onPennyDropYesButtonTapped,
      required this.viewReceiptCallback});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: entity.accordionsEntity?.length ?? 0,
      itemBuilder: (context, index) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AccodionItemWidget(
              context: context,
              index: index,
              accordions: entity.accordionsEntity ?? [],
              entity: entity,
              listContactNumber: listContactNumber,
              printData: printData,
              onPennyDropYesButtonTapped: onPennyDropYesButtonTapped,
              viewReceiptCallback: viewReceiptCallback,
            ),
            const SizedBox(
              height: Constants.kPadding16,
            )
          ],
        );
      },
    );
  }
}
