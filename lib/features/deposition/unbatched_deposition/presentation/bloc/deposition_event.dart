part of "deposition_bloc.dart";

@immutable
abstract class DepositionEvent extends Equatable {
  const DepositionEvent();

  @override
  List<Object> get props => [];
}

class DepositionResetDataEvent extends DepositionEvent {
  const DepositionResetDataEvent();
}

class GetDepositionUnBatchedPaymentsEvent extends DepositionEvent {
  final DepositionChipFilterType? depositionChipFilterType;
  final DepositionNavigatePage? navigateTo;

  const GetDepositionUnBatchedPaymentsEvent(
      {this.depositionChipFilterType, this.navigateTo});
}

class OnTapDepositionChipFilterTypeEvent extends DepositionEvent {
  final DepositionChipFilterType depositionChipFilterType;
  const OnTapDepositionChipFilterTypeEvent(
      {required this.depositionChipFilterType});
}

class ConfirmDepositionUnBatchedPaymentsEvent extends DepositionEvent {
  final CreatePayInSlipRequestModel createPayInSlipRequestModel;
  ConfirmDepositionUnBatchedPaymentsEvent(
      {required this.createPayInSlipRequestModel});
}

class GetBatteryLevelDepositionEvent extends DepositionEvent {}

class FromRectifyClickEvent extends DepositionEvent {
  final RectifyPisEntity? rectifyPisEntity;
  final PISDetailsEntity? pisDetailsEntity;
  FromRectifyClickEvent({this.rectifyPisEntity,this.pisDetailsEntity});
}

class SelectManuallyReceiptsEvent extends DepositionEvent {
  final bool? selectedValue;
  final int index;
  final RectifyReceiptType rectifyReceiptType;
  final int? rejectedReceiptIndex;

  const SelectManuallyReceiptsEvent(
      {this.selectedValue,
      required this.index,
      required this.rectifyReceiptType,
      this.rejectedReceiptIndex});
}
