part of "remove_error_receipts_bloc.dart";

sealed class RemoveErrorReceiptsEvent extends Equatable {
  const RemoveErrorReceiptsEvent();
  @override
  List<Object> get props => [];
}

final class GetErrorReceiptsEvent extends RemoveErrorReceiptsEvent {
  const GetErrorReceiptsEvent();
}

final class UpdateReceiptStatusEvent extends RemoveErrorReceiptsEvent {
  final UpdateReceiptStatusRequestModel updateReceiptStatusRequestModel;
  const UpdateReceiptStatusEvent(
      {required this.updateReceiptStatusRequestModel});
}

final class SelectAllErrReceiptsEvent extends RemoveErrorReceiptsEvent {
  final bool? selectAllValue;
  const SelectAllErrReceiptsEvent({this.selectAllValue});
}

final class SelectManuallyErrReceiptsEvent extends RemoveErrorReceiptsEvent {
  final bool? selectedValue;
  final int index;
  final String paymentMode;

  const SelectManuallyErrReceiptsEvent(
      {this.selectedValue, required this.index, required this.paymentMode});
}

final class OnViewReceiptPDFClickEvent extends RemoveErrorReceiptsEvent {
  final ReceiptDataEntity? receiptDataEntity;
  OnViewReceiptPDFClickEvent({this.receiptDataEntity});
}

final class RemoveErrorResetStateEvent extends RemoveErrorReceiptsEvent {}
