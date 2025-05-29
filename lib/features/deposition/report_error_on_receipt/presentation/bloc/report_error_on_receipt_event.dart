part of "report_error_on_receipt_bloc.dart";

sealed class ReportErrorOnReceiptEvent extends Equatable {
  const ReportErrorOnReceiptEvent();

  @override
  List<Object> get props => [];
}

final class GetReportErrorOnReceiptsEvent extends ReportErrorOnReceiptEvent {
  const GetReportErrorOnReceiptsEvent();
}

final class ReportErrorReceiptEvent extends ReportErrorOnReceiptEvent {
  final List<String> receiptNos;
  const ReportErrorReceiptEvent({required this.receiptNos});
}

final class SelectManuallyReceiptsEvent extends ReportErrorOnReceiptEvent {
  final bool? selectedValue;
  final int index;
  final bool? isRecentReceipt;

  const SelectManuallyReceiptsEvent(
      {this.selectedValue, required this.index, this.isRecentReceipt = false});
}

final class OnViewReceiptPDFClickEvent extends ReportErrorOnReceiptEvent {
  final ReceiptDataEntity? receiptDataEntity;
  OnViewReceiptPDFClickEvent({this.receiptDataEntity});
}

final class ReportErrorResetStateEvent extends ReportErrorOnReceiptEvent {}
