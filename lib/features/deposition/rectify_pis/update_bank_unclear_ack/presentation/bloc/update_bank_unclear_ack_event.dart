part of "update_bank_unclear_ack_bloc.dart";

abstract class UpdateBankUnclearAckEvent {}

class GetInitialDetailsEvent extends UpdateBankUnclearAckEvent {
  final BankBranchDepositionEntity bankBranchDepositionEntity;
  GetInitialDetailsEvent({required this.bankBranchDepositionEntity});

  @override
  List<Object?> get props => [bankBranchDepositionEntity];
}

class SelectAcknowledgmentSlipEvent extends UpdateBankUnclearAckEvent {
  final XFile? selectedAcknowledgmentSlipImage;

  SelectAcknowledgmentSlipEvent({this.selectedAcknowledgmentSlipImage});
}

class SelectBankAccountEvent extends UpdateBankUnclearAckEvent {
  final MappedBankDetailEntity? selectedMappedBankDetailEntity;

  SelectBankAccountEvent(this.selectedMappedBankDetailEntity);
}

class SubmitBankBranchDepositionEvent extends UpdateBankUnclearAckEvent {}
