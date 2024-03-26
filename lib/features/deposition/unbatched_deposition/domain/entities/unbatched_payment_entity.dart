import "package:equatable/equatable.dart";

import "../../../../../core/collection_enums.dart";

class UnBatchedPaymentEntity extends Equatable {
  UnBatchedPaymentEntity({
    this.cashListDetails,
    this.dDListDetails,
    this.chequeListDetails,
    this.cashOfflineListDetails,
    this.selectedFilterType,
  });
  final UnBatchedPaymentTypeEntity? cashListDetails;
  final UnBatchedPaymentTypeEntity? dDListDetails;
  final UnBatchedPaymentTypeEntity? chequeListDetails;
  final UnBatchedPaymentTypeEntity? cashOfflineListDetails;
  DepositionChipFilterType? selectedFilterType;

  UnBatchedPaymentEntity copyWith(
      {UnBatchedPaymentTypeEntity? cashListDetails,
      UnBatchedPaymentTypeEntity? dDListDetails,
      UnBatchedPaymentTypeEntity? chequeListDetails,
      DepositionChipFilterType? selectedFilterType,
      UnBatchedPaymentTypeEntity? cashOfflineListDetails}) {
    return UnBatchedPaymentEntity(
        cashListDetails: cashListDetails ?? this.cashListDetails,
        dDListDetails: dDListDetails ?? this.dDListDetails,
        chequeListDetails: chequeListDetails ?? this.chequeListDetails,
        cashOfflineListDetails:
            cashOfflineListDetails ?? this.cashOfflineListDetails,
        selectedFilterType: selectedFilterType ?? this.selectedFilterType);
  }

  @override
  List<Object?> get props => [
        cashListDetails,
        dDListDetails,
        chequeListDetails,
        cashOfflineListDetails,
        selectedFilterType,
      ];

  UnBatchedPaymentTypeEntity? getUnBatchedPaymentTypeEntityByType(
      DepositionChipFilterType type) {
    switch (type) {
      case DepositionChipFilterType.cash:
        return cashListDetails;
      case DepositionChipFilterType.cashOffline:
        return cashOfflineListDetails;
      case DepositionChipFilterType.dD:
        return dDListDetails;
      case DepositionChipFilterType.cheque:
        return chequeListDetails;
      case DepositionChipFilterType.receiptsWithError:
        Map<DepositionChipFilterType, List<ReceiptDataEntity>>?
            receiptsWithError = {};

        List<ReceiptDataEntity> cashList = _getReceiptsWithErrorSortedList([
          ...?cashListDetails?.paymentTypeList,
          ...?cashOfflineListDetails?.paymentTypeList,
        ]);
        List<ReceiptDataEntity> chequeList =
            _getReceiptsWithErrorSortedList(chequeListDetails?.paymentTypeList);
        List<ReceiptDataEntity> ddList =
            _getReceiptsWithErrorSortedList(dDListDetails?.paymentTypeList);
        if (cashList.isNotEmpty) {
          receiptsWithError[DepositionChipFilterType.cash] = cashList;
        }
        if (chequeList.isNotEmpty) {
          receiptsWithError[DepositionChipFilterType.cheque] = chequeList;
        }
        if (ddList.isNotEmpty) {
          receiptsWithError[DepositionChipFilterType.dD] = ddList;
        }
        return UnBatchedPaymentTypeEntity(receiptsWithError: receiptsWithError);
    }
  }

  List<ReceiptDataEntity> _getReceiptsWithErrorSortedList(
      List<ReceiptDataEntity>? receiptDataList) {
    List<ReceiptDataEntity>? sortedList = receiptDataList
        ?.where((element) => (element.hasError ?? false))
        .toList();
    sortedList?.sort((a, b) => DateTime.parse(a.errorReportedDate ?? "")
        .compareTo(DateTime.parse(b.errorReportedDate ?? "")));
    return sortedList ?? [];
  }
}

class ReceiptDataEntity extends Equatable {
  ReceiptDataEntity({
    this.receiptNo,
    this.hpaNo,
    this.branch,
    this.receiptDate,
    this.customerName,
    this.receiptAmount,
    this.accountType,
    this.paymentMode,
    this.hasError,
    this.errorReportedDate,
    this.status,
    this.isSelected = false,
  });
  final String? receiptNo;
  final String? hpaNo;
  final double? receiptAmount;
  final String? receiptDate;
  final String? customerName;
  final String? branch;
  final String? accountType;
  final String? paymentMode;
  final String? errorReportedDate;
  final bool? hasError;
  final String? status;
  bool isSelected;

  @override
  List<Object?> get props => [
        receiptNo,
        hpaNo,
        branch,
        receiptDate,
        customerName,
        receiptAmount,
        accountType,
        paymentMode,
        hasError,
        errorReportedDate,
        status,
        isSelected
      ];
}

class UnBatchedPaymentTypeEntity extends Equatable {
  final List<ReceiptDataEntity>? paymentTypeList;
  final Map<DepositionChipFilterType, List<ReceiptDataEntity>>?
      receiptsWithError;
  final double? totalAmount;
  final int? totalReceipts;

  UnBatchedPaymentTypeEntity(
      {this.paymentTypeList,
      this.totalAmount,
      this.totalReceipts,
      this.receiptsWithError});

  @override
  List<Object?> get props =>
      [paymentTypeList, totalAmount, totalAmount, receiptsWithError];
}
