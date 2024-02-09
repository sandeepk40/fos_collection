import "package:equatable/equatable.dart";

import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

class PISDetailsEntity extends Equatable {
  PISDetailsEntity copyWith({
    String? payInSlipNo,
    String? status,
    String? pisCreationDate,
    double? totalAmount,
    String? paymentMode,
    String? placeOfDeposit,
    String? branchOfDeposit,
    String? imgSlip,
    String? imgSlipName,
    List<ReceiptDataEntity>? receiptDataEntity,
  }) {
    return PISDetailsEntity(
        status: status ?? this.status,
        paymentMode: paymentMode ?? this.paymentMode,
        totalAmount: totalAmount ?? this.totalAmount,
        imgSlip: imgSlip ?? this.imgSlip,
        imgSlipName: imgSlipName ?? this.imgSlipName,
        payInSlipNo: payInSlipNo ?? this.payInSlipNo,
        pisCreationDate: pisCreationDate ?? this.pisCreationDate,
        placeOfDeposit: placeOfDeposit ?? this.placeOfDeposit,
        branchOfDeposit: branchOfDeposit ?? this.branchOfDeposit,
        receiptDataEntity: receiptDataEntity ?? this.receiptDataEntity);
  }

  final String? payInSlipNo;
  final String? status;
  final String? pisCreationDate;
  final double? totalAmount;
  final String? paymentMode;
  final String? placeOfDeposit;
  final String? branchOfDeposit;
  final String? imgSlip;
  final String? imgSlipName;
  final List<ReceiptDataEntity>? receiptDataEntity;
  PISDetailsEntity(
      {this.payInSlipNo,
      this.status,
      this.imgSlip,
      this.imgSlipName,
      this.placeOfDeposit,
      this.branchOfDeposit,
      this.paymentMode,
      this.totalAmount,
      this.pisCreationDate,
      this.receiptDataEntity});

  @override
  List<Object?> get props => [
        payInSlipNo,
        status,
        pisCreationDate,
        totalAmount,
        paymentMode,
        placeOfDeposit,
        branchOfDeposit,
        imgSlip,
        imgSlipName,
        receiptDataEntity
      ];
}
