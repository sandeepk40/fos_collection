part of "remove_error_receipts_bloc.dart";

abstract class RemoveErrorReceiptsEvent extends Equatable {
  const RemoveErrorReceiptsEvent();
  @override
  List<Object> get props => [];
}

class GetErrorReceiptsEvent extends RemoveErrorReceiptsEvent {
  const GetErrorReceiptsEvent();
}

class UpdateReceiptStatusEvent extends RemoveErrorReceiptsEvent {
  final UpdateReceiptStatusRequestModel updateReceiptStatusRequestModel;
  const UpdateReceiptStatusEvent(
      {required this.updateReceiptStatusRequestModel});
}

class SelectAllErrReceiptsEvent extends RemoveErrorReceiptsEvent {
  final bool? selectAllValue;
  const SelectAllErrReceiptsEvent({this.selectAllValue});
}

class SelectManuallyErrReceiptsEvent extends RemoveErrorReceiptsEvent {
  final bool? selectedValue;
  final int index;
  final String paymentMode;

  const SelectManuallyErrReceiptsEvent(
      {this.selectedValue, required this.index, required this.paymentMode});
}
