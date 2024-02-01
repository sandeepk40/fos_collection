part of "report_error_on_receipt_bloc.dart";

enum ReportErrorOnReceiptStatus {
  initial,
  success,
  reportErrSuccess,
  failure,
}

class ReportErrorOnReceiptState extends Equatable {
  ReportErrorOnReceiptState copyWith({
    Key? key,
    final String? errorMessage,
    final ReportErrorOnReceiptStatus? reportErrorOnReceiptState,
    final ReceiptDataEntity? receiptDataEntity,
  }) {
    return ReportErrorOnReceiptState(
        key: key ?? this.key,
        reportErrorOnReceiptState:
            reportErrorOnReceiptState ?? this.reportErrorOnReceiptState,
        receiptDataEntity: receiptDataEntity ?? this.receiptDataEntity,
        errorMessage: errorMessage ?? this.errorMessage);
  }

  const ReportErrorOnReceiptState({
    this.reportErrorOnReceiptState = ReportErrorOnReceiptStatus.initial,
    this.key,
    this.receiptDataEntity,
    this.errorMessage,
  });
  final Key? key;
  final ReportErrorOnReceiptStatus? reportErrorOnReceiptState;
  final ReceiptDataEntity? receiptDataEntity;
  final String? errorMessage;
  @override
  List<Object?> get props =>
      [key, reportErrorOnReceiptState, receiptDataEntity, errorMessage];
}
