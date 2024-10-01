part of "update_bank_unclear_ack_bloc.dart";

sealed class UpdateBankUnclearAckEvent {}

final class GetInitialDetailsEvent extends UpdateBankUnclearAckEvent {
  final BankBranchDepositionEntity bankBranchDepositionEntity;
  GetInitialDetailsEvent({required this.bankBranchDepositionEntity});
}

final class SelectAcknowledgmentSlipEvent extends UpdateBankUnclearAckEvent {
  final XFile? selectedAcknowledgmentSlipImage;
  final int index;
  SelectAcknowledgmentSlipEvent(
    this.index, {
    this.selectedAcknowledgmentSlipImage,
  });
}

final class SubmitBankBranchDepositionEvent extends UpdateBankUnclearAckEvent {}

final class DeleteServerImageEvent extends UpdateBankUnclearAckEvent {
  final int index;
  DeleteServerImageEvent(this.index);
}
