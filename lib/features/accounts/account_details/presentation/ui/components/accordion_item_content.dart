import "package:flutter/material.dart";

import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/entity/contact_number_entity.dart";
import "../../../domain/entities/account_details_entity.dart";
import "../../../domain/entities/payment_history_entity.dart";
import "borrower_coborrower_widget.dart";
import "bureau_history_widget.dart";
import "fi_location_history.dart";
import "legal_history_widget.dart";
import "linked_loan_details_widget.dart";
import "loan_details_widget.dart";
import "location_history_widget.dart";
import "payment_history_widget.dart";
import "vehicle_collateral_details_widget.dart";
import "vehicle_location_history_widget.dart";

class AccordionItemContent extends StatelessWidget {
  final int index;
  final AccountDetailsEntity entity;
  final List<ContactNumberEntity>? listContactNumber;
  final Function(PaymentHistoryItemEntity, PaymentHistoryEntity) printData;
  final Function(PaymentHistoryEntity? paymentHistoryEntity)
      onPennyDropYesButtonTapped;
  final Function(PaymentHistoryItemEntity) viewReceiptCallback;

  const AccordionItemContent({
    super.key,
    required this.index,
    required this.entity,
    required this.listContactNumber,
    required this.printData,
    required this.onPennyDropYesButtonTapped,
    required this.viewReceiptCallback,
  });

  @override
  Widget build(BuildContext context) {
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
          isOffline: entity.isOffline ?? false,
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
          contractType: entity.accountType ?? "",
          onPennyDropYesButtonTapped: () {
            onPennyDropYesButtonTapped.call(entity.paymentHistoryEntity);
          },
          listContactAddresses:
              entity.borrowerDetailsEntity?.contactAddress ?? [],
          viewReceiptCallback: viewReceiptCallback,
        );
      case AccAccordionType.locationHistory:
        return LocationHistoryWidget(
            locationHistoryEntity: entity.locationHistoryEntity);
      case AccAccordionType.fILocationHistory:
        return FILocationHistoryWidget(
            fILocationHistory: entity.fILocationHistory ?? []);
      case AccAccordionType.vehicleLocationHistory:
        return VehicleLocationHistoryWidget(
            vehicleLocationEntity: entity.vehicleLocationEntity);
      case AccAccordionType.bureauHistory:
        return BureauHistoryWidget(
          bureauHistoryEntity: entity.bureauHistoryEntity,
        );
    }
  }
}
