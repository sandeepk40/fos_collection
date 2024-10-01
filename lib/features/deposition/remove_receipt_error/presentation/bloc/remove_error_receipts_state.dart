part of "remove_error_receipts_bloc.dart";

enum RemoveErrorReceiptsStatus {
  initial,
  errReceiptsSuccess,
  updateReceiptStatusSuccess,
  updateReceiptStatusFailure,
  failure,
  none,
}

final class RemoveErrorReceiptsState extends Equatable {
  RemoveErrorReceiptsState copyWith(
      {Key? key,
      final RemoveErrorReceiptsStatus? removeErrorReceiptsStatus,
      final String? errorMessage,
      final ErrorReceiptsEntity? errorReceiptsEntity,
      final UpdateReceiptsStatusEntity? updateReceiptsStatusEntity,
      final bool? isSelectAll,
      final bool? enableRemoveErrReceiptButton,
      List<ReceiptDataEntity>? selectedReceipts}) {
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
    );
  }

  final RemoveErrorReceiptsStatus removeErrorReceiptsStatus;
  final Key? key;
  final String? errorMessage;
  final ErrorReceiptsEntity? errorReceiptsEntity;
  final UpdateReceiptsStatusEntity? updateReceiptsStatusEntity;
  final bool? isSelectAll;
  final bool? enableRemoveErrReceiptButton;
  List<ReceiptDataEntity> selectedReceipts;

  RemoveErrorReceiptsState(
      {this.removeErrorReceiptsStatus = RemoveErrorReceiptsStatus.initial,
      this.key,
      this.errorMessage,
      this.errorReceiptsEntity,
      this.updateReceiptsStatusEntity,
      this.isSelectAll = false,
      this.enableRemoveErrReceiptButton = false,
      this.selectedReceipts = const []});
  @override
  List<Object?> get props => [
        key,
        errorMessage,
        isSelectAll,
        enableRemoveErrReceiptButton,
        errorReceiptsEntity,
        updateReceiptsStatusEntity,
        selectedReceipts
      ];
}
