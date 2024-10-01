import "package:equatable/equatable.dart";

import "../../domain/entities/select_bank_account_entity.dart";

sealed class SelectBankAccountEvent extends Equatable {
  const SelectBankAccountEvent();
  @override
  List<Object> get props => [];
}

final class SelectBankAccountInitialEvent extends SelectBankAccountEvent {
  final Map<String, String> borrowerCoBorrowersMap;
  final String hpaNumber;
  final bool? isIndividual;
  const SelectBankAccountInitialEvent(
      {required this.hpaNumber,
      required this.borrowerCoBorrowersMap,
      this.isIndividual});
}

final class OnChangeSelectBankAccountEvent extends SelectBankAccountEvent {
  final String? selectedAccount;
  final int? selectAccountIndex;
  const OnChangeSelectBankAccountEvent(
      {this.selectedAccount, this.selectAccountIndex});
}

final class OnChangeIFSCCodeEvent extends SelectBankAccountEvent {
  final String? ifscCode;
  const OnChangeIFSCCodeEvent({this.ifscCode});
}

final class SelectTypeOfCustomerEvent extends SelectBankAccountEvent {
  final String? customerType;
  final Map<String, String>? borrowerCoBorrowersMap;
  const SelectTypeOfCustomerEvent(
      {this.customerType, this.borrowerCoBorrowersMap});
}

final class SelectTypeOfAccountEvent extends SelectBankAccountEvent {
  final String? accountType;
  const SelectTypeOfAccountEvent({this.accountType});
}

final class ClearDropDownValuesEvent extends SelectBankAccountEvent {
  const ClearDropDownValuesEvent();
}

final class ValidateAccountNumberEvent extends SelectBankAccountEvent {
  final String accountNumber;
  final String? confirmAccountNumber;
  const ValidateAccountNumberEvent(
      {required this.accountNumber, this.confirmAccountNumber});
}

final class ValidateIFSCCodeEvent extends SelectBankAccountEvent {
  final String ifscCode;
  const ValidateIFSCCodeEvent({required this.ifscCode});
}

final class SaveBankAccountEvent extends SelectBankAccountEvent {
  const SaveBankAccountEvent();
}

final class GetParticipatingBankListEvent extends SelectBankAccountEvent {
  const GetParticipatingBankListEvent();
}

final class EditBankAccountEvent extends SelectBankAccountEvent {
  final SelectBankAccountEntity? selectBankAccountEntity;
  const EditBankAccountEvent(this.selectBankAccountEntity);
}

final class ProceedButtonEvent extends SelectBankAccountEvent {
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
