part of "bank_branch_deposition_bloc.dart";

enum BankBranchDepositionStateStatus {
  initial,
  loading,
  submitDepositionSuccess,
  permissionCheck,
  loaded,
  failure,
}

final class BankBranchDepositionState extends Equatable {
  final Key? key;
  final BankBranchDepositionStateStatus? depositionState;
  final BankBranchDepositionEntity? bankBranchDepositionEntity;
  bool? isSubmitEnable;
  bool? isAddEnable;
  String? errorMessage;
  final List<RestrictionType>? restriction;

  BankBranchDepositionState copyWith(
      {Key? key,
      final BankBranchDepositionStateStatus? depositionState,
      final BankBranchDepositionEntity? bankBranchDepositionEntity,
      bool? isSubmitEnable,
      bool? isAddEnable,
      String? errorMessage,
      List<RestrictionType>? restriction}) {
    return BankBranchDepositionState(
        key: key ?? this.key,
        depositionState: depositionState ?? this.depositionState,
        bankBranchDepositionEntity: bankBranchDepositionEntity?.copyWith() ??
            this.bankBranchDepositionEntity?.copyWith(),
        isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
        isAddEnable: isAddEnable ?? this.isAddEnable,
        errorMessage: errorMessage ?? this.errorMessage,
        restriction: restriction ?? null);
  }

  BankBranchDepositionState({
    this.key,
    this.depositionState = BankBranchDepositionStateStatus.initial,
    this.bankBranchDepositionEntity,
    this.isSubmitEnable,
    this.isAddEnable,
    this.errorMessage,
    this.restriction,
  });

  @override
  List<Object?> get props => [
        key,
        depositionState,
        bankBranchDepositionEntity,
        isSubmitEnable,
        isAddEnable,
        errorMessage,
        restriction,
      ];
}
