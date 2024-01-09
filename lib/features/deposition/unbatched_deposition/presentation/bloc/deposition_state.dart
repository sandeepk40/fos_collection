part of "deposition_bloc.dart";

enum DepositionStatus {
  initial,
  unBatchedSuccess,
  createPayInSlipSuccess,
  failure,
  none,
  checkRestriction,
  submit
}

class DepositionDataState extends Equatable {
  DepositionDataState copyWith(
      {Key? key,
      final DepositionStatus? depositionState,
      final String? errorMessage,
      final UnBatchedPaymentEntity? unBatchedPaymentEntity,
      final CreatePayInSlipEntity? createPayInSlipEntity,
      List<RestrictionType>? restriction}) {
    return DepositionDataState(
        key: key ?? this.key,
        depositionState: depositionState ?? this.depositionState,
        unBatchedPaymentEntity:
            unBatchedPaymentEntity?.copyWith() ?? this.unBatchedPaymentEntity,
        createPayInSlipEntity:
            createPayInSlipEntity?.copyWith() ?? this.createPayInSlipEntity,
        restriction: restriction ?? this.restriction);
  }

  final DepositionStatus depositionState;
  final Key? key;
  final String? errorMessage;
  final UnBatchedPaymentEntity? unBatchedPaymentEntity;
  final CreatePayInSlipEntity? createPayInSlipEntity;
  final List<RestrictionType>? restriction;
  const DepositionDataState({
    this.depositionState = DepositionStatus.initial,
    this.key,
    this.errorMessage,
    this.unBatchedPaymentEntity,
    this.createPayInSlipEntity,
    this.restriction,
  });

  @override
  List<Object?> get props => [
        depositionState,
        key,
        unBatchedPaymentEntity,
        createPayInSlipEntity,
        restriction,
      ];
}
