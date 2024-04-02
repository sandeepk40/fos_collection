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

  // @override
  // List<Object?> get props => [bankBranchDepositionEntity];
}

class SearchBankBranchAndCode extends BankBranchDepositionEvent {
  final String searchString;

  SearchBankBranchAndCode(this.searchString);
}

class SelectAcknowledgmentSlipEvent extends BankBranchDepositionEvent {
  final XFile? selectedAcknowledgmentSlipImage;
  final String? acknowledgementSlipName;
  final int index;

  SelectAcknowledgmentSlipEvent(this.index,
      {this.selectedAcknowledgmentSlipImage, this.acknowledgementSlipName});
}

class SelectBankBranchAndCodeEvent extends BankBranchDepositionEvent {
  final int? index;

  SelectBankBranchAndCodeEvent(this.index);
}

class SelectBankAccountEvent extends BankBranchDepositionEvent {
  final MappedBankDetailEntity? selectedMappedBankDetailEntity;
  final int index;
  SelectBankAccountEvent(this.index, this.selectedMappedBankDetailEntity);
}

class ClearBankBranchAndCodeEvent extends BankBranchDepositionEvent {}

class SubmitBankBranchDepositionEvent extends BankBranchDepositionEvent {}

class GetBankListMappedToUserEvent extends BankBranchDepositionEvent {}

class GetMMFSLBranchesEvent extends BankBranchDepositionEvent {}

class GetLocationDetailsEvent extends BankBranchDepositionEvent {}

class AddBankBranchAckPisWidgetEvent extends BankBranchDepositionEvent {}

class DeleteBankBranchAckPisWidgetEvent extends BankBranchDepositionEvent {
  final int index;

  DeleteBankBranchAckPisWidgetEvent(this.index);
}

class DeleteServerImageEvent extends BankBranchDepositionEvent {
  final int index;

  DeleteServerImageEvent(this.index);
}
