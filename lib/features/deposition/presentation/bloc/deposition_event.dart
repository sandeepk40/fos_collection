part of 'deposition_bloc.dart';

@immutable
abstract class DepositionEvent extends Equatable {
  const DepositionEvent();

  @override
  List<Object> get props => [];
}

class GetDepositionUnBatchedPaymentsEvent extends DepositionEvent {
  const GetDepositionUnBatchedPaymentsEvent();
}

class onTapDepositionChipFilterTypeEvent extends DepositionEvent {
  final DepositionChipFilterType depositionChipFilterType;
  const onTapDepositionChipFilterTypeEvent(
      {required this.depositionChipFilterType});
}

//TODO: check with api
class ConfirmDepositionUnBatchedPaymentsEvent extends DepositionEvent {
  const ConfirmDepositionUnBatchedPaymentsEvent();
}
