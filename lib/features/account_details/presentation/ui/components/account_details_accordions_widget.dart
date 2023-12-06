import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/collection_enums.dart";
import "linked_loan_details_widget.dart";
import "loan_details_widget.dart";
import "payment_history_widget.dart";
import "vehicle_collateral_details_widget.dart";
import "../../../../../core/collection_enums.dart";
import "../../../domain/entities/accordion_entity.dart";
import "../../../domain/entities/account_details_entity.dart";
import "../../bloc/account_details_bloc.dart";
import "accordion_widget.dart";
import "borrower_coborrower_widget.dart";
import "bureau_history_widget.dart";

class AccountDetailsAccordionsWidget extends StatelessWidget {
  final AccountDetailsEntity entity;
  const AccountDetailsAccordionsWidget({super.key, required this.entity});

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
              accordionItemWidget(
                  context, index, entity.accordionsEntity ?? [], entity),
              const SizedBox(
                height: Constants.kPadding16,
              )
            ],
          );
        });
  }

  Widget accordionItemWidget(BuildContext context, int index,
      List<AccordionEntity> accordions, AccountDetailsEntity entity) {
    return AccordionWidget(
      onExpansionChanged: (isExpanded) {
        getPaymentHistory(
            context, entity.accordionsEntity![index].accordionType,
            isExpanded: isExpanded);
        context.read<AccountDetailsBloc>().add(AccountAccordionExpandEvent(
            isExpanded: isExpanded, accordionIndex: index));
      },
      isEnable: accordions[index].isEnable && !(entity.isOffline ?? false),
      title: accordions[index].title,
      content: accordionItemContent(index, entity),
      isExpanded: accordions[index].isExpanded,
      contentHeight:
          setContentHeight(entity.accordionsEntity![index].accordionType),
    );
  }

  Widget accordionItemContent(int index, AccountDetailsEntity entity) {
    switch (entity.accordionsEntity![index].accordionType) {
      case AccAccordionType.borrowerDetails:
        return BorrowerCoBorrowerWidget(entity: entity);
      case AccAccordionType.loanDetails:
        return LoanDetailsWidget(
          accountDetailsEntity: entity,
        );
      case AccAccordionType.vehicleCollateralDetails:
        return VehicleCollateralDetailsWidget(
          accountDetailsEntity: entity,
        );
      case AccAccordionType.linkedLoanDetails:
        return LinkedLoanDetailsWidget(accountDetailsEntity: entity);
      case AccAccordionType.legalHistory:
        // TODO: Handle this case.
        break;
      case AccAccordionType.paymentHistory:
        return PaymentHistoryWidget(accountDetailsEntity: entity);
      case AccAccordionType.locationHistory:
        // TODO: Handle this case.
        break;
      case AccAccordionType.bureauHistory:
        return BureauHistoryWidget(
          accountDetailsEntity: entity,
        );
    }
    return const SizedBox();
  }

  double? setContentHeight(AccAccordionType content) {
    switch (content) {
      case AccAccordionType.vehicleCollateralDetails:
        return 210;
      default:
        return null;
    }
  }

  void getPaymentHistory(BuildContext context, AccAccordionType content,
      {bool isExpanded = false}) {
    switch (content) {
      case AccAccordionType.paymentHistory:
        if (isExpanded) {
          context.read<AccountDetailsBloc>().add(GetPaymentHistoryEvent());
        }
        break;
      default:
        return;
    }
  }
}
