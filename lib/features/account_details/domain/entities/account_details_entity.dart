import 'dart:core';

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
  List<CoBorrowerGuarantorEntity>? coBorrowerGuarantorEntity;
  LoanDetailsEntity? loanDetailsEntity;
  CollateralDetailsEntity? collateralDetailsEntity;
  List<LinkedLoanEntity>? linkedLoanEntity;
  LegalHistoryEntity? legalHistoryEntity;
  BureauHistoryEntity? bureauHistoryEntity;

  AccountDetailsEntity(
      {this.customerDetailsEntity,
      this.paymentHistoryEntity,
      this.borrowerDetailsEntity,
      this.coBorrowerGuarantorEntity,
      this.loanDetailsEntity,
      this.collateralDetailsEntity,
      this.linkedLoanEntity,
      this.legalHistoryEntity,
      this.bureauHistoryEntity});
}
