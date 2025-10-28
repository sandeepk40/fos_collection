import "dart:collection";
import "dart:core";
import "package:equatable/equatable.dart";
import "../../data/model/account_details_response_model.dart";
import "account_details_alert_entity.dart";
import "loan_bank_account_entity.dart";
import "location_history_entity.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../presentation/ui/components/table_widget.dart";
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
import "vehicle_location_entity.dart";

class AccountDetailsEntity extends Equatable {
  String? hpaNumber;
  String? loanAccountBranchCode;
  String? allocatedUser;
  String? accountType;
  CustomerDetailsEntity? customerDetailsEntity;
  PaymentHistoryEntity? paymentHistoryEntity;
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
  bool? allocatedToCurrentUser;
  List<AccountDetailsAlertEntity>? alerts;
  bool? isOffline;
  LocationHistoryEntity? locationHistoryEntity;
  LoanBankAccountEntity? loanBankAccountEntity;
  String? srVisitReqStat;
  DateTime? srVisitStatusDspDate;
  DateTime? srVisitStatusExpDate;
  bool? isUserHasLimitedAccess;
  bool? isRepaymentAboveTwoLakh;
  List<FILocationHistory>? fILocationHistory;
  VehicleLocationEntity? vehicleLocationEntity;

  AccountDetailsEntity(
      {this.hpaNumber,
      this.loanAccountBranchCode,
      this.allocatedUser,
      this.accountType,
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
      this.isOffline,
      this.allocatedToCurrentUser,
      this.alerts,
      this.locationHistoryEntity,
      this.loanBankAccountEntity,
      this.isRepaymentAboveTwoLakh,
      this.srVisitReqStat,
      this.srVisitStatusDspDate,
      this.isUserHasLimitedAccess,
      this.fILocationHistory,
      this.srVisitStatusExpDate,
      this.vehicleLocationEntity});

  AccountDetailsEntity copyWith(
      {CustomerDetailsEntity? customerDetailsEntity,
      List<AccordionEntity>? accordionsEntity,
      List<String>? borrowerCoBorrowerTabs,
      List<CoBorrowerEntity>? coBorrowerEntity,
      List<GuarantorEntity>? guarantorEntity,
      PaymentHistoryEntity? paymentHistoryEntity,
      List<FILocationHistory>? fILocationHistory,
      LocationHistoryEntity? locationHistoryEntity,
      LegalHistoryEntity? legalHistoryEntity,
      bool? isOffline,
      bool? allocatedToCurrentUser,
      LoanBankAccountEntity? loanBankAccountEntity,
      String? srVisitReqStat,
      DateTime? srVisitStatusDspDate,
      DateTime? srVisitStatusExpDate,
      bool? isRepaymentAboveTwoLakh,
      VehicleLocationEntity? vehicleLocationEntity}) {
    return AccountDetailsEntity(
      hpaNumber: hpaNumber ?? "",
      loanAccountBranchCode: loanAccountBranchCode ?? "",
      allocatedUser: allocatedUser ?? "",
      accountType: accountType ?? "",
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
      legalHistoryEntity: legalHistoryEntity ?? this.legalHistoryEntity,
      linkedLoanEntity: linkedLoanEntity,
      loanDetailsEntity: loanDetailsEntity,
      paymentHistoryEntity: paymentHistoryEntity ?? this.paymentHistoryEntity,
      accordionsEntity: accordionsEntity ?? this.accordionsEntity,
      allocatedToCurrentUser:
          allocatedToCurrentUser ?? this.allocatedToCurrentUser,
      alerts: alerts,
      locationHistoryEntity:
          locationHistoryEntity ?? this.locationHistoryEntity,
      loanBankAccountEntity:
          loanBankAccountEntity ?? this.loanBankAccountEntity,
      srVisitReqStat: srVisitReqStat ?? this.srVisitReqStat,
      srVisitStatusDspDate: srVisitStatusDspDate ?? this.srVisitStatusDspDate,
      isUserHasLimitedAccess: isUserHasLimitedAccess ?? false,
      srVisitStatusExpDate: srVisitStatusExpDate ?? this.srVisitStatusExpDate,
      fILocationHistory: fILocationHistory ?? this.fILocationHistory,
      isRepaymentAboveTwoLakh:
          isRepaymentAboveTwoLakh ?? this.isRepaymentAboveTwoLakh,
      vehicleLocationEntity:
          vehicleLocationEntity ?? this.vehicleLocationEntity,
    );
  }

  List<AccordionEntity>? getAccordions(
      {bool? paymentHistoryExpand = false, bool? isOffline = false}) {
    accordionsEntity = [
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kBorrowerLabel,
          accordionType: AccAccordionType.borrowerDetails),
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kLoanDetailsLabel,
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
          isEnable: true,
          isExpanded: false,
          title: kLegalHistoryLabel,
          accordionType: AccAccordionType.legalHistory),
      AccordionEntity(
          isEnable: true,
          isExpanded: paymentHistoryExpand ?? false,
          title: kPaymentHistoryLabel,
          accordionType: AccAccordionType.paymentHistory),
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kLocationHistoryLabel,
          accordionType: AccAccordionType.locationHistory),
      AccordionEntity(
          isEnable: !(isOffline ?? true),
          isExpanded: false,
          title: kFILocationHistoryLabel,
          accordionType: AccAccordionType.fILocationHistory),
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kVehicleLocationHistoryLabel,
          accordionType: AccAccordionType.vehicleLocationHistory),
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kBureauHistoryLabel,
          accordionType: AccAccordionType.bureauHistory),
    ];
    return accordionsEntity;
  }

  List<AccordionEntity>? getSmeAccordions(
      {bool? paymentHistoryExpand = false, bool? isOffline = false}) {
    accordionsEntity = [
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kBorrowerLabel,
          accordionType: AccAccordionType.borrowerDetails),
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: kLoanDetailsLabel,
          accordionType: AccAccordionType.loanDetails),
      AccordionEntity(
          isEnable: true,
          isExpanded: paymentHistoryExpand ?? false,
          title: kPaymentHistoryLabel,
          accordionType: AccAccordionType.paymentHistory),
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
    int noOfAccountsTotal = 0;
    int caseCountTotal = 0;
    double amountOverDueTotal = 0.00;

    linkedLoanEntity?.forEach((linkedLoanData) {
      noOfAccountsTotal += (linkedLoanData.noOfAccounts ?? 0);
      caseCountTotal += (linkedLoanData.caseCount ?? 0);
      amountOverDueTotal += (linkedLoanData.amountOverdue ?? 0.00);

      data["${linkedLoanData.businessLine}"] = [
        TableCell(cellText: "${linkedLoanData.noOfAccounts}"),
        TableCell(cellText: "${linkedLoanData.caseCount}"),
        TableCell(
            cellText:
                "${CommonUtils.formatAmountWithCommas(linkedLoanData.amountOverdue ?? 0.0)}")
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

  int getLinkedLoanDetailsCount() {
    int noOfAccountsTotal = 0;
    linkedLoanEntity?.forEach((linkedLoanData) {
      noOfAccountsTotal += (linkedLoanData.noOfAccounts ?? 0);
    });
    return noOfAccountsTotal;
  }

  @override
  List<Object?> get props => [
        accordionsEntity,
        paymentHistoryEntity,
        loanBankAccountEntity,
        vehicleLocationEntity
      ];
}
