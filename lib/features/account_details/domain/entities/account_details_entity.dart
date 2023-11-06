import "dart:core";
import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_strings.dart";
import "accordion_entity.dart";
import "borrower_details_entity.dart";
import "bureau_history_entity.dart";
import "co_borrower_guarantor_entity.dart";
import "collateral_details_entity.dart";
import "customer_details_entity.dart";
import "legal_history_entity.dart";
import "linked_loan_entity.dart";
import "loan_details_entity.dart";
import "payment_history_entity.dart";

class AccountDetailsEntity {
  CustomerDetailsEntity? customerDetailsEntity;
  List<PaymentHistoryEntity>? paymentHistoryEntity;
  BorrowerDetailsEntity? borrowerDetailsEntity;
  List<CoBorrowerGuarantorEntity>? coBorrowerEntity;
  List<CoBorrowerGuarantorEntity>? guarantorEntity;
  LoanDetailsEntity? loanDetailsEntity;
  CollateralDetailsEntity? collateralDetailsEntity;
  List<LinkedLoanEntity>? linkedLoanEntity;
  LegalHistoryEntity? legalHistoryEntity;
  BureauHistoryEntity? bureauHistoryEntity;
  List<AccordionEntity>? accordionsEntity;
  List<String>? borrowerCoBorrowerTabs;
  bool? isOffline;

  AccountDetailsEntity(
      {this.customerDetailsEntity,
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
      List<CoBorrowerGuarantorEntity>? coBorrowerEntity,
      List<CoBorrowerGuarantorEntity>? guarantorEntity,
      bool? isOffline}) {
    return AccountDetailsEntity(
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
          accordionType: AccAccordionType.borrorwerCoborrower),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: kPaymentDetailsLabel,
          accordionType: AccAccordionType.paymentDetails),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: kVehicleDetailsLabel,
          accordionType: AccAccordionType.vehicleCollateralDetails),
      AccordionEntity(
          isEnable: false,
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
          isEnable: false,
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
}
