part of "bank_branch_deposition_bloc.dart";

enum BankBranchDepositionStateStatus {
  initial,
  loading,
  submitDepositionSuccess,
  loaded,
  failure,
}

class BankBranchDepositionState extends Equatable {
  final Key? key;
  final BankBranchDepositionStateStatus? depositionState;
  final BankBranchDepositionEntity? bankBranchDepositionEntity;
  bool? isSubmitEnable;
  String? errorMessage;

  BankBranchDepositionState copyWith({
    Key? key,
    final BankBranchDepositionStateStatus? depositionState,
    final BankBranchDepositionEntity? bankBranchDepositionEntity,
    bool? isSubmitEnable,
    String? errorMessage,
  }) {
    return BankBranchDepositionState(
      key: key ?? this.key,
      depositionState: depositionState ?? this.depositionState,
      bankBranchDepositionEntity: bankBranchDepositionEntity?.copyWith() ??
          this.bankBranchDepositionEntity?.copyWith(),
      isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  BankBranchDepositionState({
    this.key,
    this.depositionState = BankBranchDepositionStateStatus.initial,
    this.bankBranchDepositionEntity,
    this.isSubmitEnable,
    this.errorMessage,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [
        depositionState,
        bankBranchDepositionEntity,
        isSubmitEnable,
        errorMessage,
      ];
}

enum PlaceOfDepositType {
  bank,
  mmfslBranch,
}
