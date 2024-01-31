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
  final String receiptNo;
  const ReportErrorReceiptEvent({required this.receiptNo});
}
