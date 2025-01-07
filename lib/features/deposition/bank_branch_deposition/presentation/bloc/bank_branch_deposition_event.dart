part of "bank_branch_deposition_bloc.dart";

sealed class BankBranchDepositionEvent {}

final class SelectPlaceOfDepositEvent extends BankBranchDepositionEvent {
  final PlaceOfDepositType placeOfDepositType;

  SelectPlaceOfDepositEvent(this.placeOfDepositType);
}

final class GetInitialDetailsEvent extends BankBranchDepositionEvent {
  final BankBranchDepositionEntity bankBranchDepositionEntity;
  GetInitialDetailsEvent({required this.bankBranchDepositionEntity});
}

// final class SearchBankBranchAndCode extends BankBranchDepositionEvent {
//   final String searchString;

//   SearchBankBranchAndCode(this.searchString);
// }

final class SelectAcknowledgmentSlipEvent extends BankBranchDepositionEvent {
  final XFile? selectedAcknowledgmentSlipImage;
  final String? acknowledgementSlipName;
  final int index;

  SelectAcknowledgmentSlipEvent(this.index,
      {this.selectedAcknowledgmentSlipImage, this.acknowledgementSlipName});
}

// final class SelectBankBranchAndCodeEvent extends BankBranchDepositionEvent {
//   final int? index;

//   SelectBankBranchAndCodeEvent(this.index);
// }

final class SelectBankAccountEvent extends BankBranchDepositionEvent {
  final MappedBankDetailEntity? selectedBankDetailEntity;
  SelectBankAccountEvent(this.selectedBankDetailEntity);
}

// final class ClearBankBranchAndCodeEvent extends BankBranchDepositionEvent {}

final class SubmitBankBranchDepositionEvent extends BankBranchDepositionEvent {}

final class GetBankListMappedToUserEvent extends BankBranchDepositionEvent {}

final class GetMMFSLBranchesEvent extends BankBranchDepositionEvent {}

final class GetLocationDetailsEvent extends BankBranchDepositionEvent {}

final class AddBankBranchAckPisWidgetEvent extends BankBranchDepositionEvent {}

// final class DeleteBankBranchAckPisWidgetEvent
//     extends BankBranchDepositionEvent {
//   final int index;

//   DeleteBankBranchAckPisWidgetEvent(this.index);
// }

final class DeleteServerImageEvent extends BankBranchDepositionEvent {
  final int index;

  DeleteServerImageEvent(this.index);
}
