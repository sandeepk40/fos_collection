import "package:equatable/equatable.dart";
import "package:flutter/cupertino.dart";

import "../../domain/entities/select_bank_account_entity.dart";

@immutable
abstract class SelectBankAccountEvent extends Equatable {
  const SelectBankAccountEvent();
  @override
  List<Object> get props => [];
}

class SelectBankAccountInitialEvent extends SelectBankAccountEvent {
  final Map<String, String> borrowerCoBorrowersMap;
  final String hpaNumber;
  final bool? isIndividual;
  const SelectBankAccountInitialEvent(
      {required this.hpaNumber,
      required this.borrowerCoBorrowersMap,
      this.isIndividual});
}

class OnChangeSelectBankAccountEvent extends SelectBankAccountEvent {
  final String? selectedAccount;
  final int? selectAccountIndex;
  const OnChangeSelectBankAccountEvent(
      {this.selectedAccount, this.selectAccountIndex});
}

class OnChangeIFSCCodeEvent extends SelectBankAccountEvent {
  final String? ifscCode;
  const OnChangeIFSCCodeEvent({this.ifscCode});
}

class SelectTypeOfCustomerEvent extends SelectBankAccountEvent {
  final String? customerType;
  final Map<String, String>? borrowerCoBorrowersMap;
  const SelectTypeOfCustomerEvent(
      {this.customerType, this.borrowerCoBorrowersMap});
}

class SelectTypeOfAccountEvent extends SelectBankAccountEvent {
  final String? accountType;
  const SelectTypeOfAccountEvent({this.accountType});
}

class ClearDropDownValuesEvent extends SelectBankAccountEvent {
  const ClearDropDownValuesEvent();
}

class ValidateAccountNumberEvent extends SelectBankAccountEvent {
  final String accountNumber;
  final String? confirmAccountNumber;
  const ValidateAccountNumberEvent(
      {required this.accountNumber, this.confirmAccountNumber});
}

class ValidateIFSCCodeEvent extends SelectBankAccountEvent {
  final String ifscCode;
  const ValidateIFSCCodeEvent({required this.ifscCode});
}

class SaveBankAccountEvent extends SelectBankAccountEvent {
  const SaveBankAccountEvent();
}

class GetParticipatingBankListEvent extends SelectBankAccountEvent {
  const GetParticipatingBankListEvent();
}

class EditBankAccountEvent extends SelectBankAccountEvent {
  final SelectBankAccountEntity? selectBankAccountEntity;
  const EditBankAccountEvent(this.selectBankAccountEntity);
}

class ProceedButtonEvent extends SelectBankAccountEvent {
  final SelectBankAccountEntity selectBankAccountEntity;
  final int? count;
  final bool isTryAgain;
  final bool isPennyDropCompleted;
  const ProceedButtonEvent(
      {required this.selectBankAccountEntity,
      this.count,
      this.isTryAgain = false,
      this.isPennyDropCompleted = false});
}
