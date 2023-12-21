part of "bank_branch_deposition_bloc.dart";

enum BankBranchDepositionStateStatus {
  initial,
  loading,
  getBankBranchDepositionDetail,
  getBank,
  getMMFSLBankBranch,
  submitDeposition,
  failure,
}

class BankBranchDepositionState extends Equatable {
  final BankBranchDepositionStateStatus depositionState;

  BankBranchDepositionState({
    this.depositionState = BankBranchDepositionStateStatus.initial,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [
        depositionState,
      ];
}
