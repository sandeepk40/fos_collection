import "package:equatable/equatable.dart";

import "../../../bank_branch_deposition/domain/entities/bank_branch_ack_pis_entity.dart";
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
    String? reason,
    String? reasonType,
    List<BankBranchAckPisEntity>? listBankBranchAckPisEntity,
    String? branchName,
    String? branchCode,
    bool? isCashCollectedOffline,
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
      reasonType: reasonType ?? this.reasonType,
      reason: reason ?? this.reason,
      receiptDataEntity: receiptDataEntity ?? this.receiptDataEntity,
      listBankBranchAckPisEntity:
          listBankBranchAckPisEntity ?? this.listBankBranchAckPisEntity,
      branchName: branchName ?? this.branchName,
      branchCode: branchCode ?? this.branchCode,
      isCashCollectedOffline:
          isCashCollectedOffline ?? this.isCashCollectedOffline,
    );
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
  final String? reason;
  final String? reasonType;
  final String? branchName;
  final String? branchCode;
  bool? isCashCollectedOffline;
  final List<ReceiptDataEntity>? receiptDataEntity;
  List<BankBranchAckPisEntity>? listBankBranchAckPisEntity;

  PISDetailsEntity({
    this.payInSlipNo,
    this.status,
    this.imgSlip,
    this.imgSlipName,
    this.placeOfDeposit,
    this.branchOfDeposit,
    this.paymentMode,
    this.totalAmount,
    this.pisCreationDate,
    this.receiptDataEntity,
    this.reason,
    this.reasonType,
    this.listBankBranchAckPisEntity,
    this.branchName,
    this.branchCode,
    this.isCashCollectedOffline,
  });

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
        receiptDataEntity,
        reasonType,
        reason,
        listBankBranchAckPisEntity,
        branchName,
        branchCode,
        isCashCollectedOffline,
      ];
}
