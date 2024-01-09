part of "bank_branch_deposition_bloc.dart";

enum BankBranchDepositionStateStatus {
  initial,
  loading,
  submitDepositionSuccess,
  loaded,
  failure,
  checkRestriction,
  submit
}

class BankBranchDepositionState extends Equatable {
  final Key? key;
  final BankBranchDepositionStateStatus? depositionState;
  final BankBranchDepositionEntity? bankBranchDepositionEntity;
  bool? isSubmitEnable;
  String? errorMessage;
  final List<RestrictionType>? restriction;

  BankBranchDepositionState copyWith(
      {Key? key,
      final BankBranchDepositionStateStatus? depositionState,
      final BankBranchDepositionEntity? bankBranchDepositionEntity,
      bool? isSubmitEnable,
      String? errorMessage,
      List<RestrictionType>? restriction}) {
    return BankBranchDepositionState(
        key: key ?? this.key,
        depositionState: depositionState ?? this.depositionState,
        bankBranchDepositionEntity: bankBranchDepositionEntity?.copyWith() ??
            this.bankBranchDepositionEntity?.copyWith(),
        isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
        errorMessage: errorMessage ?? this.errorMessage,
        restriction: restriction ?? this.restriction);
  }

  BankBranchDepositionState({
    this.key,
    this.depositionState = BankBranchDepositionStateStatus.initial,
    this.bankBranchDepositionEntity,
    this.isSubmitEnable,
    this.errorMessage,
    this.restriction,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [
        depositionState,
        bankBranchDepositionEntity,
        isSubmitEnable,
        errorMessage,
        restriction,
      ];
}

enum PlaceOfDepositType {
  bank,
  mmfslBranch,
}
