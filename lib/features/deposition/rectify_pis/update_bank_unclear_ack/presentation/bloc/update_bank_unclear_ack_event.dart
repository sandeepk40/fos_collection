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
  final int index;
  SelectAcknowledgmentSlipEvent(
    this.index, {
    this.selectedAcknowledgmentSlipImage,
  });
}

class SubmitBankBranchDepositionEvent extends UpdateBankUnclearAckEvent {}

class DeleteServerImageEvent extends UpdateBankUnclearAckEvent {
  final int index;
  DeleteServerImageEvent(this.index);
}
