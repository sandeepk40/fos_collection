part of "remove_error_receipts_bloc.dart";

enum RemoveErrorReceiptsStatus {
  initial,
  errReceiptsSuccess,
  updateReceiptStatusSuccess,
  updateReceiptStatusFailure,
  failure,
  none,
  viewReceiptPDFSuccess,
  viewReceiptPDFLoading
}

final class RemoveErrorReceiptsState extends Equatable {
  RemoveErrorReceiptsState copyWith({
    Key? key,
    final RemoveErrorReceiptsStatus? removeErrorReceiptsStatus,
    final String? errorMessage,
    final ErrorReceiptsEntity? errorReceiptsEntity,
    final UpdateReceiptsStatusEntity? updateReceiptsStatusEntity,
    final bool? isSelectAll,
    final bool? enableRemoveErrReceiptButton,
    List<ReceiptDataEntity>? selectedReceipts,
    final FileType? docType,
    final String? receiptPDFData,
    final String? fileName,
  }) {
    return RemoveErrorReceiptsState(
        key: key ?? this.key,
        removeErrorReceiptsStatus:
            removeErrorReceiptsStatus ?? this.removeErrorReceiptsStatus,
        errorMessage: errorMessage ?? this.errorMessage,
        errorReceiptsEntity: errorReceiptsEntity ?? this.errorReceiptsEntity,
        updateReceiptsStatusEntity:
            updateReceiptsStatusEntity ?? this.updateReceiptsStatusEntity,
        isSelectAll: isSelectAll ?? this.isSelectAll,
        enableRemoveErrReceiptButton:
            enableRemoveErrReceiptButton ?? this.enableRemoveErrReceiptButton,
        selectedReceipts: selectedReceipts ?? this.selectedReceipts,
        docType: docType ?? this.docType,
        receiptPDFData: receiptPDFData ?? this.receiptPDFData,
        fileName: fileName ?? this.fileName);
  }

  final RemoveErrorReceiptsStatus removeErrorReceiptsStatus;
  final Key? key;
  final String? errorMessage;
  final ErrorReceiptsEntity? errorReceiptsEntity;
  final UpdateReceiptsStatusEntity? updateReceiptsStatusEntity;
  final bool? isSelectAll;
  final bool? enableRemoveErrReceiptButton;
  List<ReceiptDataEntity> selectedReceipts;
  final FileType? docType;
  final String? receiptPDFData;
  final String? fileName;

  RemoveErrorReceiptsState({
    this.removeErrorReceiptsStatus = RemoveErrorReceiptsStatus.initial,
    this.key,
    this.errorMessage,
    this.errorReceiptsEntity,
    this.updateReceiptsStatusEntity,
    this.isSelectAll = false,
    this.enableRemoveErrReceiptButton = false,
    this.selectedReceipts = const [],
    this.docType,
    this.receiptPDFData,
    this.fileName,
  });
  @override
  List<Object?> get props => [
        key,
        errorMessage,
        isSelectAll,
        enableRemoveErrReceiptButton,
        errorReceiptsEntity,
        updateReceiptsStatusEntity,
        selectedReceipts,
        docType,
        fileName,
        receiptPDFData
      ];
}
