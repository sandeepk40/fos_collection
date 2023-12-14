part of "deposition_bloc.dart";

enum DepositionStatus {
  initial,
  unBatchedSuccess,
  createPayInSlipSuccess,
  failure,
  none,
}

abstract class DepositionState extends Equatable {
  const DepositionState();
}

class DepositionDataState extends DepositionState {
  DepositionDataState copyWith({
    Key? key,
    final DepositionStatus? depositionState,
    final String? errorMessage,
    final UnBatchedPaymentEntity? unBatchedPaymentEntity,
    final CreatePayInSlipEntity? createPayInSlipEntity,
  }) {
    return DepositionDataState(
        key: key ?? this.key,
        depositionState: depositionState ?? this.depositionState,
        unBatchedPaymentEntity:
            unBatchedPaymentEntity?.copyWith() ?? this.unBatchedPaymentEntity,
        createPayInSlipEntity:
            createPayInSlipEntity?.copyWith() ?? this.createPayInSlipEntity);
  }

  final DepositionStatus depositionState;
  final Key? key;
  final String? errorMessage;
  final UnBatchedPaymentEntity? unBatchedPaymentEntity;
  final CreatePayInSlipEntity? createPayInSlipEntity;

  const DepositionDataState(
      {this.depositionState = DepositionStatus.initial,
      this.key,
      this.errorMessage,
      this.unBatchedPaymentEntity,
      this.createPayInSlipEntity});

  @override
  List<Object?> get props =>
      [depositionState, key, unBatchedPaymentEntity, createPayInSlipEntity];
}
