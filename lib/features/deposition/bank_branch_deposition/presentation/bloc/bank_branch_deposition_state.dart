part of "bank_branch_deposition_bloc.dart";

enum BankBranchDepositionStateStatus {
  initial,
  loading,
  submitDepositionSuccess,
  failure,
}

class BankBranchDepositionState extends Equatable {
  BankBranchDepositionState copyWith({
    Key? key,
    final BankBranchDepositionStateStatus? depositionState,
    final BankBranchDepositionEntity? bankBranchDepositionEntity,
  }) {
    return BankBranchDepositionState(
      key: key ?? this.key,
      depositionState: depositionState ?? this.depositionState,
      bankBranchDepositionEntity: bankBranchDepositionEntity?.copyWith() ??
          this.bankBranchDepositionEntity?.copyWith(),
    );
  }

  final Key? key;
  final BankBranchDepositionStateStatus? depositionState;
  final BankBranchDepositionEntity? bankBranchDepositionEntity;

  BankBranchDepositionState({
    this.key,
    this.depositionState = BankBranchDepositionStateStatus.initial,
    this.bankBranchDepositionEntity,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [
        depositionState,
        bankBranchDepositionEntity,
      ];
}

enum PlaceOfDepositType {
  bank,
  mmfslBranch,
}
