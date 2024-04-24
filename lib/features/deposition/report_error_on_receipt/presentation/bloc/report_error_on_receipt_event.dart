part of "report_error_on_receipt_bloc.dart";

@immutable
abstract class ReportErrorOnReceiptEvent extends Equatable {
  const ReportErrorOnReceiptEvent();

  @override
  List<Object> get props => [];
}

class GetReportErrorOnReceiptsEvent extends ReportErrorOnReceiptEvent {
  const GetReportErrorOnReceiptsEvent();
}

class ReportErrorReceiptEvent extends ReportErrorOnReceiptEvent {
  final List<String> receiptNos;
  const ReportErrorReceiptEvent({required this.receiptNos});
}

class SelectManuallyReceiptsEvent extends ReportErrorOnReceiptEvent {
  final bool? selectedValue;
  final int index;
  final bool? isRecentReceipt;

  const SelectManuallyReceiptsEvent(
      {this.selectedValue, required this.index, this.isRecentReceipt = false});
}
