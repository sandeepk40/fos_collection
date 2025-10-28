import "package:flutter/material.dart";

import "../../../../../../../../core/collection_enums.dart";
import "../../../../../../../accounts/account_details/domain/entities/account_details_entity.dart";

import "sme_borrower_coborrower_widget.dart";
import "sme_loan_details_widget.dart";
import "sme_payment_history_widget.dart";

class SmeAccordionItemContent extends StatelessWidget {
  final int index;
  final AccountDetailsEntity entity;

  const SmeAccordionItemContent({
    super.key,
    required this.index,
    required this.entity,
  });

  @override
  Widget build(BuildContext context) {
    switch (entity.accordionsEntity![index].accordionType) {
      case AccAccordionType.borrowerDetails:
        return SMEBorrowerCoBorrowerWidget(entity: entity);
      case AccAccordionType.loanDetails:
        return SmeLoanDetailsWidget(
          loanDetailsEntity: entity.loanDetailsEntity,
        );
      case AccAccordionType.paymentHistory:
        return SmePaymentHistoryWidget(
          installmentAmount: entity.loanDetailsEntity?.installmentAmount,
          paymentHistoryEntity: entity.paymentHistoryEntity,
          isOffline: entity.isOffline ?? false,
          contractType: entity.accountType ?? "",
        );

      default:
        return SizedBox(
          width: 0,
          height: 0,
        );
    }
  }
}
