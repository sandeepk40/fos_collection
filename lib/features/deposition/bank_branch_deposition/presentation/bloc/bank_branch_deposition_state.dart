part of "bank_branch_deposition_bloc.dart";

enum BankBranchDepositionStateStatus {
  initial,
  loading,
  submitDepositionSuccess,
  failure,
}

class BankBranchDepositionState extends Equatable {
  final Key? key;
  final BankBranchDepositionStateStatus? depositionState;
  final BankBranchDepositionEntity? bankBranchDepositionEntity;
  bool? isSubmitEnable;

  BankBranchDepositionState copyWith({
    Key? key,
    final BankBranchDepositionStateStatus? depositionState,
    final BankBranchDepositionEntity? bankBranchDepositionEntity,
    bool? isSubmitEnable,
  }) {
    return BankBranchDepositionState(
      key: key ?? this.key,
      depositionState: depositionState ?? this.depositionState,
      bankBranchDepositionEntity: bankBranchDepositionEntity?.copyWith() ??
          this.bankBranchDepositionEntity?.copyWith(),
      isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
    );
  }

  BankBranchDepositionState({
    this.key,
    this.depositionState = BankBranchDepositionStateStatus.initial,
    this.bankBranchDepositionEntity,
    this.isSubmitEnable,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [
        depositionState,
        bankBranchDepositionEntity,
        isSubmitEnable,
      ];
}

enum PlaceOfDepositType {
  bank,
  mmfslBranch,
}
