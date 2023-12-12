part of 'deposition_bloc.dart';

@immutable
abstract class DepositionState extends Equatable {
  const DepositionState();

  @override
  List<Object> get props => [];
}

class DepositionInitialState extends DepositionState {}

class DepositionLoadingState extends DepositionState {}

class DepositionFailedState extends DepositionState {
  const DepositionFailedState(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}

class DepositionCompletedState extends DepositionState {
  final DepositionUnBatchedPaymentEntity? depositionUnBatchedPaymentEntity;

  @override
  List<Object> get props => [
        {depositionUnBatchedPaymentEntity}
      ];

  const DepositionCompletedState({this.depositionUnBatchedPaymentEntity});
}

class CreatedPayInSlipLoadingState extends DepositionState {}

class CreatedPayInSlipCompletedSlipState extends DepositionState {
  final CreatePayInSlipEntity? createPayInSlipEntity;

  @override
  List<Object> get props => [
        {createPayInSlipEntity}
      ];

  const CreatedPayInSlipCompletedSlipState({this.createPayInSlipEntity});
}

class CreatedPayInSlipLoadingState extends DepositionState {}

class CreatedPayInSlipCompletedSlipState extends DepositionState {
  final CreatePayInSlipEntity? createPayInSlipEntity;

  @override
  List<Object> get props => [
        {createPayInSlipEntity}
      ];

  const CreatedPayInSlipCompletedSlipState({this.createPayInSlipEntity});
}
