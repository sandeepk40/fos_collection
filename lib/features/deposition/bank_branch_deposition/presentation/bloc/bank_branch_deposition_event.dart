part of "bank_branch_deposition_bloc.dart";

@immutable
abstract class BankBranchDepositionEvent {}

class SelectPlaceOfDepositEvent extends BankBranchDepositionEvent {
  final PlaceOfDepositType placeOfDepositType;

  SelectPlaceOfDepositEvent(this.placeOfDepositType);
}

class GetInitialDetailsEvent extends BankBranchDepositionEvent {
  final BankBranchDepositionEntity bankBranchDepositionEntity;
  GetInitialDetailsEvent({required this.bankBranchDepositionEntity});

  @override
  List<Object?> get props => [bankBranchDepositionEntity];
}

class SearchBankBranchAndCode extends BankBranchDepositionEvent {
  final String searchString;

  SearchBankBranchAndCode(this.searchString);
}

class SelectAcknowledgmentSlipEvent extends BankBranchDepositionEvent {
  final XFile? selectedAcknowledgmentSlipImage;

  SelectAcknowledgmentSlipEvent({this.selectedAcknowledgmentSlipImage});
}

class SelectBankBranchAndCodeEvent extends BankBranchDepositionEvent {
  final int? index;

  SelectBankBranchAndCodeEvent(this.index);
}

class SelectBankAccountEvent extends BankBranchDepositionEvent {
  final String? selectedBranchName;

  SelectBankAccountEvent(this.selectedBranchName);
}

class ClearBankBranchAndCodeEvent extends BankBranchDepositionEvent {}

class SubmitBankBranchDepositionEvent extends BankBranchDepositionEvent {}

class GetBankListMappedToUserEvent extends BankBranchDepositionEvent {}

class GetLocationDetailsEvent extends BankBranchDepositionEvent {}

class CheckAllDeniedRestrictionBankDepositionEvent
    extends BankBranchDepositionEvent {
  @override
  List<Object?> get props => [];
}
