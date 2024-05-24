import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../domain/entities/contact_address_entity.dart";
import "../../../domain/entities/payment_history_entity.dart";
import "legal_history_widget.dart";
import "linked_loan_details_widget.dart";
import "loan_details_widget.dart";
import "location_history_widget.dart";
import "payment_history_widget.dart";
import "vehicle_collateral_details_widget.dart";
import "../../../domain/entities/accordion_entity.dart";
import "../../../domain/entities/account_details_entity.dart";
import "../../bloc/account_details_bloc.dart";
import "accordion_widget.dart";
import "borrower_coborrower_widget.dart";
import "bureau_history_widget.dart";

class AccountDetailsAccordionsWidget extends StatelessWidget {
  final AccountDetailsEntity entity;
  final List<ContactNumberEntity>? listContactNumber;

  AccountDetailsAccordionsWidget(
      {super.key,
      required this.entity,
      required this.printData,
      this.listContactNumber,
      required this.onPennyDropYesButtonTapped});

  Function(PaymentHistoryItemEntity, PaymentHistoryEntity) printData;
  Function(PaymentHistoryEntity? paymentHistoryEntity)
      onPennyDropYesButtonTapped;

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

  //tODO - Create stateless widget
  Widget accordionItemWidget(BuildContext context, int index,
      List<AccordionEntity> accordions, AccountDetailsEntity entity) {
    return AccordionWidget(
      onExpansionChanged: (isExpanded) {
        context.read<AccountDetailsBloc>().add(AccountAccordionExpandEvent(
            isExpanded: isExpanded,
            accordionIndex: index,
            accordionType: entity.accordionsEntity![index].accordionType));
      },
      isEnable: accordions[index].isEnable &&
          (!(entity.isOffline ?? false) ||
              isEnableOffline(entity, index) ||
              isEnableLoanDetailsOffline(entity, index) ||
              isEnableVehicleDetailsOffline(entity, index) ||
              isEnableBorrowerOffline(entity, index)),
      title: accordions[index].title,
      content: accordionItemContent(index, entity),
      isExpanded: accordions[index].isExpanded,
      contentHeight:
          setContentHeight(entity.accordionsEntity![index].accordionType),
    );
  }

  bool isEnableOffline(AccountDetailsEntity entity, int index) {
    return entity.accordionsEntity![index].accordionType ==
        AccAccordionType.paymentHistory;
  }

  bool isEnableLoanDetailsOffline(AccountDetailsEntity entity, int index) {
    return entity.accordionsEntity![index].accordionType ==
        AccAccordionType.loanDetails;
  }

  bool isEnableVehicleDetailsOffline(AccountDetailsEntity entity, int index) {
    return entity.accordionsEntity![index].accordionType ==
        AccAccordionType.vehicleCollateralDetails;
  }

  bool isEnableBorrowerOffline(AccountDetailsEntity entity, int index) {
    return entity.accordionsEntity![index].accordionType ==
        AccAccordionType.borrowerDetails;
  }

  //TODO - Create stateless widget
  Widget accordionItemContent(int index, AccountDetailsEntity entity) {
    switch (entity.accordionsEntity![index].accordionType) {
      case AccAccordionType.borrowerDetails:
        return BorrowerCoBorrowerWidget(entity: entity);
      case AccAccordionType.loanDetails:
        return LoanDetailsWidget(
          loanDetailsEntity: entity.loanDetailsEntity,
        );
      case AccAccordionType.vehicleCollateralDetails:
        return VehicleCollateralDetailsWidget(
          collateralDetailsEntity: entity.collateralDetailsEntity,
        );
      case AccAccordionType.linkedLoanDetails:
        return LinkedLoanDetailsWidget(accountDetailsEntity: entity);
      case AccAccordionType.legalHistory:
        return LegalHistoryWidget(
          legalHistoryEntity: entity.legalHistoryEntity,
        );
      case AccAccordionType.paymentHistory:
        return PaymentHistoryWidget(
          installmentAmount: entity.loanDetailsEntity?.installmentAmount,
          listContactNumber: listContactNumber ?? [],
          paymentHistoryEntity: entity.paymentHistoryEntity,
          isOffline: entity.isOffline ?? false,
          printData: printData,
          borrowerDetailsEntity: entity.borrowerDetailsEntity,
          coBorrowerEntity: entity.coBorrowerEntity,
          onPennyDropYesButtonTapped: () {
            onPennyDropYesButtonTapped.call(entity.paymentHistoryEntity);
          },
          listContactAddresses:
              entity.borrowerDetailsEntity?.contactAddress ?? [],
        );
      case AccAccordionType.locationHistory:
        return LocationHistoryWidget(
            locationHistoryEntity: entity.locationHistoryEntity);
      case AccAccordionType.bureauHistory:
        return BureauHistoryWidget(
          bureauHistoryEntity: entity.bureauHistoryEntity,
        );
    }
  }

  double? setContentHeight(AccAccordionType content) {
    switch (content) {
      case AccAccordionType.vehicleCollateralDetails:
        return 210;
      case AccAccordionType.locationHistory:
        return 120;
      case AccAccordionType.legalHistory:
        return 210;
      default:
        return null;
    }
  }
}
