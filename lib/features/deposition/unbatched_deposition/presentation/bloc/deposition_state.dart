part of "deposition_bloc.dart";

enum DepositionStatus {
  initial,
  unBatchedSuccess,
  createPayInSlipSuccess,
  createPayInSlipFailure,
  permissionCheck,
  rectifyPisSuccess,
  failure,
  none,
  viewReceiptPDFSuccess,
  getPisDetailsSuccess,
}

enum DepositionListener {
  lowBatteryLevelWarning,
  lowBatteryLevelDanger,
}

final class DepositionDataState extends Equatable {
  DepositionDataState copyWith({
    Key? key,
    final DepositionStatus? depositionState,
    final String? errorMessage,
    final bool? isButtonEnable,
    final UnBatchedPaymentEntity? unBatchedPaymentEntity,
    final CreatePayInSlipEntity? createPayInSlipEntity,
    List<RestrictionType>? restriction,
    DepositionListener? depositionListener,
    final PISDetailsEntity? rejectedPisDetailsEntity,
    final RectifyPisEntity? rectifyPisEntity,
    final bool? isRectify,
    final BankBranchDepositionEntity? bankBranchDepositionEntity,
    final DepositionNavigatePage? navigateTo,
    final List<ReceiptDataEntity>? selectedReceiptsToRectify,
    final List<ReceiptDataEntity>? toBeAdjustedReceipts,
    final FileType? docType,
    final String? receiptPDFData,
    final String? fileName,
    final PISDetailsEntity? createdPisDetailsEntity,
  }) {
    return DepositionDataState(
      key: key ?? this.key,
      isButtonEnable: isButtonEnable ?? this.isButtonEnable,
      depositionState: depositionState ?? this.depositionState,
      unBatchedPaymentEntity:
          unBatchedPaymentEntity?.copyWith() ?? this.unBatchedPaymentEntity,
      createPayInSlipEntity:
          createPayInSlipEntity?.copyWith() ?? this.createPayInSlipEntity,
      restriction: restriction ?? null,
      depositionListener: depositionListener ?? null,
      rejectedPisDetailsEntity:
          rejectedPisDetailsEntity?.copyWith() ?? this.rejectedPisDetailsEntity,
      rectifyPisEntity: rectifyPisEntity?.copyWith() ?? this.rectifyPisEntity,
      isRectify: isRectify ?? false,
      bankBranchDepositionEntity:
          bankBranchDepositionEntity ?? this.bankBranchDepositionEntity,
      navigateTo: navigateTo ?? this.navigateTo,
      selectedReceiptsToRectify:
          selectedReceiptsToRectify ?? this.selectedReceiptsToRectify,
      toBeAdjustedReceipts: toBeAdjustedReceipts ?? this.toBeAdjustedReceipts,
      docType: docType ?? this.docType,
      receiptPDFData: receiptPDFData ?? this.receiptPDFData,
      fileName: fileName ?? this.fileName,
      createdPisDetailsEntity:
          createdPisDetailsEntity ?? this.createdPisDetailsEntity,
    );
  }

  final DepositionStatus depositionState;
  final Key? key;
  final String? errorMessage;
  final UnBatchedPaymentEntity? unBatchedPaymentEntity;
  final CreatePayInSlipEntity? createPayInSlipEntity;
  final List<RestrictionType>? restriction;
  final DepositionListener? depositionListener;
  final PISDetailsEntity? rejectedPisDetailsEntity;
  final RectifyPisEntity? rectifyPisEntity;
  final bool isRectify;
  final bool? isButtonEnable;
  final BankBranchDepositionEntity? bankBranchDepositionEntity;
  final DepositionNavigatePage? navigateTo;
  final List<ReceiptDataEntity>? selectedReceiptsToRectify;
  final List<ReceiptDataEntity>? toBeAdjustedReceipts;
  final FileType? docType;
  final String? receiptPDFData;
  final String? fileName;
  final PISDetailsEntity? createdPisDetailsEntity;

  const DepositionDataState({
    this.depositionState = DepositionStatus.initial,
    this.key,
    this.isButtonEnable,
    this.errorMessage,
    this.unBatchedPaymentEntity,
    this.createPayInSlipEntity,
    this.restriction,
    this.depositionListener,
    this.rejectedPisDetailsEntity,
    this.rectifyPisEntity,
    this.isRectify = false,
    this.bankBranchDepositionEntity,
    this.navigateTo,
    this.selectedReceiptsToRectify = const [],
    this.toBeAdjustedReceipts = const [],
    this.docType,
    this.receiptPDFData,
    this.fileName,
    this.createdPisDetailsEntity,
  });

  @override
  List<Object?> get props => [
        depositionState,
        key,
        isButtonEnable,
        unBatchedPaymentEntity,
        createPayInSlipEntity,
        restriction,
        rejectedPisDetailsEntity,
        rectifyPisEntity,
        isRectify,
        bankBranchDepositionEntity,
        navigateTo,
        selectedReceiptsToRectify,
        toBeAdjustedReceipts,
        docType,
        fileName,
        receiptPDFData
      ];
}
