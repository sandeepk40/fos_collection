part of "report_error_on_receipt_bloc.dart";

enum ReportErrorOnReceiptStatus {
  initial,
  success,
  reportErrSuccess,
  failure,
  viewReceiptPDFSuccess,
  viewReceiptPDFLoading
}

final class ReportErrorOnReceiptState extends Equatable {
  ReportErrorOnReceiptState copyWith({
    Key? key,
    final String? errorMessage,
    final ReportErrorOnReceiptStatus? reportErrorOnReceiptState,
    final ReceiptDataEntity? receiptDataEntity,
    final List<ReceiptDataEntity>? rejectedReceipts,
    final List<ReceiptDataEntity>? selectedReceipts,
    final bool? enableReportErrReceiptButton,
    final FileType? docType,
    final String? receiptPDFData,
    final String? fileName,
  }) {
    return ReportErrorOnReceiptState(
      key: key ?? this.key,
      reportErrorOnReceiptState:
          reportErrorOnReceiptState ?? this.reportErrorOnReceiptState,
      receiptDataEntity: receiptDataEntity ?? this.receiptDataEntity,
      errorMessage: errorMessage ?? this.errorMessage,
      rejectedReceipts: rejectedReceipts ?? this.rejectedReceipts,
      selectedReceipts: selectedReceipts ?? this.selectedReceipts,
      enableReportErrReceiptButton:
          enableReportErrReceiptButton ?? this.enableReportErrReceiptButton,
      docType: docType ?? this.docType,
      receiptPDFData: receiptPDFData ?? this.receiptPDFData,
      fileName: fileName ?? this.fileName,
    );
  }

  const ReportErrorOnReceiptState(
      {this.reportErrorOnReceiptState = ReportErrorOnReceiptStatus.initial,
      this.key,
      this.receiptDataEntity,
      this.errorMessage,
      this.rejectedReceipts,
      this.selectedReceipts = const [],
      this.enableReportErrReceiptButton = false,
      this.docType,
      this.receiptPDFData,
      this.fileName});
  final Key? key;
  final ReportErrorOnReceiptStatus? reportErrorOnReceiptState;
  final ReceiptDataEntity? receiptDataEntity;
  final String? errorMessage;
  final List<ReceiptDataEntity>? rejectedReceipts;
  final List<ReceiptDataEntity> selectedReceipts;
  final bool? enableReportErrReceiptButton;
  final FileType? docType;
  final String? receiptPDFData;
  final String? fileName;

  @override
  List<Object?> get props => [
        key,
        reportErrorOnReceiptState,
        receiptDataEntity,
        errorMessage,
        rejectedReceipts,
        selectedReceipts,
        enableReportErrReceiptButton,
        docType,
        fileName,
        receiptPDFData
      ];
}
