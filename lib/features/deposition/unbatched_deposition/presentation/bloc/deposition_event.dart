part of "deposition_bloc.dart";

sealed class DepositionEvent extends Equatable {
  const DepositionEvent();

  @override
  List<Object> get props => [];
}

final class DepositionResetDataEvent extends DepositionEvent {
  const DepositionResetDataEvent();
}

final class GetDepositionUnBatchedPaymentsEvent extends DepositionEvent {
  final DepositionChipFilterType? depositionChipFilterType;
  final DepositionNavigatePage? navigateTo;

  const GetDepositionUnBatchedPaymentsEvent(
      {this.depositionChipFilterType, this.navigateTo});
}

final class OnTapDepositionChipFilterTypeEvent extends DepositionEvent {
  final DepositionChipFilterType depositionChipFilterType;
  const OnTapDepositionChipFilterTypeEvent(
      {required this.depositionChipFilterType});
}

final class ConfirmDepositionUnBatchedPaymentsEvent extends DepositionEvent {
  final CreatePayInSlipRequestModel createPayInSlipRequestModel;
  ConfirmDepositionUnBatchedPaymentsEvent(
      {required this.createPayInSlipRequestModel});
}

final class GetBatteryLevelDepositionEvent extends DepositionEvent {}

final class FromRectifyClickEvent extends DepositionEvent {
  final RectifyPisEntity? rectifyPisEntity;
  final PISDetailsEntity? pisDetailsEntity;
  FromRectifyClickEvent({this.rectifyPisEntity, this.pisDetailsEntity});
}

final class SelectManuallyReceiptsEvent extends DepositionEvent {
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

final class OnViewDepositionReceiptPDFClickEvent extends DepositionEvent {
  final ReceiptDataEntity? receiptDataEntity;
  OnViewDepositionReceiptPDFClickEvent({this.receiptDataEntity});
}

final class DepositionResetStateEvent extends DepositionEvent {}

final class OnGoToSubmitPISEvent extends DepositionEvent {
  final PISDetailsRequestModel pisDetailsRequestModel;
  OnGoToSubmitPISEvent({required this.pisDetailsRequestModel});
}
