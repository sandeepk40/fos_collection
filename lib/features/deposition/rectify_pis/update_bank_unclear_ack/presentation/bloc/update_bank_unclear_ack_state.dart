part of "update_bank_unclear_ack_bloc.dart";

enum UpdateBankUnclearAckStateStatus {
  initial,
  loaded,
  loading,
  failure,
  submitDepositionSuccess,
}

class UpdateBankUnclearAckState extends Equatable {
  final Key? key;
  final UpdateBankUnclearAckStateStatus? depositionState;
  final BankBranchDepositionEntity? bankBranchDepositionEntity;
  bool? isSubmitEnable;
  String? errorMessage;

  UpdateBankUnclearAckState copyWith({
    Key? key,
    final UpdateBankUnclearAckStateStatus? depositionState,
    final BankBranchDepositionEntity? bankBranchDepositionEntity,
    bool? isSubmitEnable,
    String? errorMessage,
  }) {
    return UpdateBankUnclearAckState(
      key: key ?? this.key,
      depositionState: depositionState ?? this.depositionState,
      bankBranchDepositionEntity: bankBranchDepositionEntity?.copyWith() ??
          this.bankBranchDepositionEntity?.copyWith(),
      isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  UpdateBankUnclearAckState({
    this.key,
    this.depositionState = UpdateBankUnclearAckStateStatus.initial,
    this.bankBranchDepositionEntity,
    this.isSubmitEnable,
    this.errorMessage,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [
        key,
        depositionState,
        bankBranchDepositionEntity,
        isSubmitEnable,
        errorMessage,
      ];
}
