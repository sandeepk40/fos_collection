import "package:equatable/equatable.dart";

import "../../../../../core/collection_enums.dart";

class UnBatchedPaymentEntity extends Equatable {
  UnBatchedPaymentEntity(
      {this.cashListDetails,
      this.dDListDetails,
      this.chequeListDetails,
      this.selectedFilterType});
  final UnBatchedPaymentTypeEntity? cashListDetails;
  final UnBatchedPaymentTypeEntity? dDListDetails;
  final UnBatchedPaymentTypeEntity? chequeListDetails;
  DepositionChipFilterType? selectedFilterType;

  UnBatchedPaymentEntity copyWith(
      {UnBatchedPaymentTypeEntity? cashListDetails,
      UnBatchedPaymentTypeEntity? dDListDetails,
      UnBatchedPaymentTypeEntity? chequeListDetails,
      DepositionChipFilterType? selectedFilterType}) {
    return UnBatchedPaymentEntity(
        cashListDetails: cashListDetails ?? this.cashListDetails,
        dDListDetails: dDListDetails ?? this.dDListDetails,
        chequeListDetails: chequeListDetails ?? this.chequeListDetails,
        selectedFilterType: selectedFilterType ?? this.selectedFilterType);
  }

  @override
  List<Object?> get props =>
      [cashListDetails, dDListDetails, chequeListDetails, selectedFilterType];

  UnBatchedPaymentTypeEntity? getUnBatchedPaymentTypeEntityByType(
      DepositionChipFilterType type) {
    switch (type) {
      case DepositionChipFilterType.cash:
        return cashListDetails;
      case DepositionChipFilterType.dD:
        return dDListDetails;
      case DepositionChipFilterType.cheque:
        return chequeListDetails;
    }
  }
}

class ReceiptDataEntity extends Equatable {
  ReceiptDataEntity(
      {this.receiptNo,
      this.hpaNo,
      this.branch,
      this.receiptDate,
      this.customerName,
      this.receiptAmount,
      this.accountType,
      this.paymentMode,
      this.hasError,
      this.errorReportedDate});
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
        errorReportedDate
      ];
}

class UnBatchedPaymentTypeEntity extends Equatable {
  final List<ReceiptDataEntity>? paymentTypeList;
  final double? totalAmount;
  final int? totalReceipts;

  UnBatchedPaymentTypeEntity(
      {this.paymentTypeList, this.totalAmount, this.totalReceipts});

  @override
  List<Object?> get props => [paymentTypeList, totalAmount, totalAmount];
}
