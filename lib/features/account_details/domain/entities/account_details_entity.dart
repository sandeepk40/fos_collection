import "dart:collection";
import "dart:core";
import "package:equatable/equatable.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";
import "../../../../core/utils/common_utils.dart";
import "../../presentation/ui/components/table_widget.dart";

import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_strings.dart";
import "accordion_entity.dart";
import "borrower_details_entity.dart";
import "bureau_history_entity.dart";
import "co_borrower_guarantor_entity.dart";
import "collateral_details_entity.dart";
import "customer_details_entity.dart";
import "guarantor_entity.dart";
import "legal_history_entity.dart";
import "linked_loan_entity.dart";
import "loan_details_entity.dart";
import "payment_history_entity.dart";

class AccountDetailsEntity
   extends  Equatable
{
  String? hpaNumber;
  CustomerDetailsEntity? customerDetailsEntity;
  List<PaymentHistoryEntity>? paymentHistoryEntity;
  BorrowerDetailsEntity? borrowerDetailsEntity;
  List<CoBorrowerEntity>? coBorrowerEntity;
  List<GuarantorEntity>? guarantorEntity;
  LoanDetailsEntity? loanDetailsEntity;
  CollateralDetailsEntity? collateralDetailsEntity;
  List<LinkedLoanEntity>? linkedLoanEntity;
  LegalHistoryEntity? legalHistoryEntity;
  BureauHistoryEntity? bureauHistoryEntity;
  List<AccordionEntity>? accordionsEntity;
  List<String>? borrowerCoBorrowerTabs;
  bool? isOffline;

  AccountDetailsEntity(
      {this.hpaNumber,
      this.customerDetailsEntity,
      this.paymentHistoryEntity,
      this.borrowerDetailsEntity,
      this.coBorrowerEntity,
      this.guarantorEntity,
      this.loanDetailsEntity,
      this.collateralDetailsEntity,
      this.linkedLoanEntity,
      this.legalHistoryEntity,
      this.bureauHistoryEntity,
      this.borrowerCoBorrowerTabs,
      this.accordionsEntity,
      this.isOffline});

  AccountDetailsEntity copyWith(
      {CustomerDetailsEntity? customerDetailsEntity,
      List<AccordionEntity>? accordionsEntity,
      List<String>? borrowerCoBorrowerTabs,
      List<CoBorrowerEntity>? coBorrowerEntity,
      List<GuarantorEntity>? guarantorEntity,
      bool? isOffline}) {
    return AccountDetailsEntity(
        hpaNumber: hpaNumber ?? "",
        isOffline: isOffline ?? this.isOffline,
        borrowerDetailsEntity: borrowerDetailsEntity,
        borrowerCoBorrowerTabs:
            borrowerCoBorrowerTabs ?? this.borrowerCoBorrowerTabs,
        bureauHistoryEntity: bureauHistoryEntity,
        coBorrowerEntity: coBorrowerEntity ?? this.coBorrowerEntity,
        guarantorEntity: guarantorEntity ?? this.guarantorEntity,
        collateralDetailsEntity: collateralDetailsEntity,
        customerDetailsEntity:
            customerDetailsEntity ?? this.customerDetailsEntity,
        legalHistoryEntity: legalHistoryEntity,
        linkedLoanEntity: linkedLoanEntity,
        loanDetailsEntity: loanDetailsEntity,
        paymentHistoryEntity: paymentHistoryEntity,
        accordionsEntity: accordionsEntity ?? this.accordionsEntity);
  }

  List<AccordionEntity>? getAccordions() {
    accordionsEntity = [
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kBorrowerLabel,
          accordionType: AccAccordionType.borrowerDetails),
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kPaymentDetailsLabel,
          accordionType: AccAccordionType.loanDetails),
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kVehicleDetailsLabel,
          accordionType: AccAccordionType.vehicleCollateralDetails),
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kLinkedLoanDetailsLabel,
          accordionType: AccAccordionType.linkedLoanDetails),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: kLegalHistoryLabel,
          accordionType: AccAccordionType.legalHistory),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: kPaymentHistoryLabel,
          accordionType: AccAccordionType.paymentHistory),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: kLocationHistoryLabel,
          accordionType: AccAccordionType.locationHistory),
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kBureauHistoryLabel,
          accordionType: AccAccordionType.bureauHistory),
    ];
    return accordionsEntity;
  }

  List<String>? getBorrowerCoBorrowerTabs() {
    borrowerCoBorrowerTabs = ["Borrower", "Co-Borrower", "Guarantor"];
    return borrowerCoBorrowerTabs;
  }

  LinkedHashMap<String, List<TableCell>> getLinkedLoanDetails() {
    LinkedHashMap<String, List<TableCell>> data = LinkedHashMap();
    data[kBusinessLine] = [
      TableCell(cellText: kNoOfAccounts, isHeader: true),
      TableCell(cellText: kNpcBdDlCaseCount, isHeader: true),
      TableCell(cellText: kAmountOverdue, isHeader: true)
    ];
    double noOfAccountsTotal = 0.00;
    double caseCountTotal = 0.00;
    double amountOverDueTotal = 0.00;

    linkedLoanEntity?.forEach((linkedLoanData) {
      noOfAccountsTotal += (linkedLoanData.noOfAccounts ?? 0.00);
      caseCountTotal += (linkedLoanData.caseCount ?? 0.00);
      amountOverDueTotal += (linkedLoanData.amountOverdue ?? 0.00);

      data["${linkedLoanData.businessLine}"] = [
        TableCell(cellText: "${linkedLoanData.noOfAccounts}"),
        TableCell(cellText: "${linkedLoanData.caseCount}"),
        TableCell(cellText: "₹${linkedLoanData.amountOverdue}")
      ];
    });
    data[kTotal] = [
      TableCell(cellText: "$noOfAccountsTotal", isBoldText: true),
      TableCell(cellText: "$caseCountTotal", isBoldText: true),
      TableCell(
          cellText: "${CommonUtils.formatAmountWithCommas(amountOverDueTotal)}",
          isBoldText: true)
    ];
    return data;
  }

  @override
  List<Object?> get props => [accordionsEntity];
}
