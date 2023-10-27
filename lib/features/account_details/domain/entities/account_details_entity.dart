import 'dart:core';
import 'package:fos_collection/features/account_details/domain/entities/accordion_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/bureau_history_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/co_borrower_guarantor_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/collateral_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/customer_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/legal_history_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/linked_loan_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/loan_details_entity.dart';
import 'package:fos_collection/features/account_details/domain/entities/payment_history_entity.dart';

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
      this.accordionsEntity});

  AccountDetailsEntity copyWith({
    List<AccordionEntity>? accordionsEntity,
    List<String>? borrowerCoBorrowerTabs,
    List<CoBorrowerGuarantorEntity>? coBorrowerEntity,
    List<CoBorrowerGuarantorEntity>? guarantorEntity,
  }) {
    return AccountDetailsEntity(
        borrowerDetailsEntity: this.borrowerDetailsEntity,
        borrowerCoBorrowerTabs:
            borrowerCoBorrowerTabs ?? this.borrowerCoBorrowerTabs,
        bureauHistoryEntity: this.bureauHistoryEntity,
        coBorrowerEntity: coBorrowerEntity ?? this.coBorrowerEntity,
        guarantorEntity: guarantorEntity ?? this.guarantorEntity,
        collateralDetailsEntity: this.collateralDetailsEntity,
        customerDetailsEntity: this.customerDetailsEntity,
        legalHistoryEntity: this.legalHistoryEntity,
        linkedLoanEntity: this.linkedLoanEntity,
        loanDetailsEntity: this.loanDetailsEntity,
        paymentHistoryEntity: this.paymentHistoryEntity,
        accordionsEntity: accordionsEntity ?? this.accordionsEntity);
  }

  List<AccordionEntity>? getAccordions() {
    accordionsEntity = [
      AccordionEntity(
          isEnable: true,
          isExpanded: false,
          title: 'Borrower/Co-Borrower/Guarantor',
          accordionType: AccAccordionType.borrorwerCoborrower),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: 'Payment Details',
          accordionType: AccAccordionType.paymentDetails),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: 'Vehicle/Collateral Details',
          accordionType: AccAccordionType.vehicleCollateralDetails),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: 'Linked Loan Details',
          accordionType: AccAccordionType.linkedLoanDetails),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: 'Legal History',
          accordionType: AccAccordionType.legalHistory),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: 'Payment History',
          accordionType: AccAccordionType.paymentHistory),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: 'Location History',
          accordionType: AccAccordionType.locationHistory),
      AccordionEntity(
          isEnable: false,
          isExpanded: false,
          title: 'Bureau History',
          accordionType: AccAccordionType.bureauHistory),
    ];
    return accordionsEntity;
  }

  List<CoBorrowerGuarantorEntity>? getCoBorrowerListEntity() {
    coBorrowerEntity = [
      CoBorrowerGuarantorEntity(
        title: 'CoBorrower',
        mobileNumber: 'xxxxxxxxxx',
        firstName: 'Mahindra',
        lastName: 'Finance1',
        middleName: 'Mahindra',
        permanentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
        currentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
      ),
      CoBorrowerGuarantorEntity(
        title: 'CoBorrower',
        mobileNumber: 'xxxxxxxxxx',
        firstName: 'Mahindra',
        lastName: 'Finance2',
        middleName: 'Mahindra',
        permanentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
        currentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
      ),
      CoBorrowerGuarantorEntity(
        title: 'CoBorrower',
        mobileNumber: 'xxxxxxxxxx',
        firstName: 'Mahindra',
        lastName: 'Finance3',
        middleName: 'Mahindra',
        permanentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
        currentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
      ),
      CoBorrowerGuarantorEntity(
        title: 'CoBorrower',
        mobileNumber: 'xxxxxxxxxx',
        firstName: 'Mahindra',
        lastName: 'Finance4',
        middleName: 'Mahindra',
        permanentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
        currentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
      ),
    ];
    return coBorrowerEntity;
  }

  List<CoBorrowerGuarantorEntity>? getGuarantorListEntity() {
    guarantorEntity = [
      CoBorrowerGuarantorEntity(
        title: 'Guarantor',
        mobileNumber: 'xxxxxxxxxx',
        firstName: 'Mahindra',
        lastName: 'Finance5',
        middleName: 'Mahindra',
        permanentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
        currentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
      ),
      CoBorrowerGuarantorEntity(
        title: 'Guarantor',
        mobileNumber: 'xxxxxxxxxx',
        firstName: 'Mahindra',
        lastName: 'Finance6',
        middleName: 'Mahindra',
        permanentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
        currentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
      ),
      CoBorrowerGuarantorEntity(
        title: 'Guarantor',
        mobileNumber: 'xxxxxxxxxx',
        firstName: 'Mahindra',
        lastName: 'Finance7',
        middleName: 'Mahindra',
        permanentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
        currentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
      ),
      CoBorrowerGuarantorEntity(
        title: 'Guarantor',
        mobileNumber: 'xxxxxxxxxx',
        firstName: 'Mahindra',
        lastName: 'Finance8',
        middleName: 'Mahindra',
        permanentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
        currentAddress: Address(
            addressLine1: '345-B, 2/7, Shanti Mahal Bldg',
            addressLine2: 'S.K Marg',
            city: 'Palghar',
            state: 'Maharastra'),
      ),
    ];
    return guarantorEntity;
  }

  List<String>? getBorrowerCoBorrowerTabs() {
    borrowerCoBorrowerTabs = ['Borrower', 'Co-Borrower', 'Guarantor'];
    return borrowerCoBorrowerTabs;
  }
}
