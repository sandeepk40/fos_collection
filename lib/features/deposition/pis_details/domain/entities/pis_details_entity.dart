import "package:equatable/equatable.dart";

import "../../../bank_branch_deposition/domain/entities/bank_branch_ack_pis_entity.dart";
import "../../../bank_branch_deposition/domain/entities/mapped_bank_detail_entity.dart";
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
    List<ReceiptDataEntity>? receiptDataEntity,
    String? reason,
    String? reasonType,
    List<AckPisEntity>? listAckPisEntity,
    String? branchName,
    String? branchCode,
    String? tcCode,
    MappedBankDetailEntity? bankDetailEntity,
    bool? isCashCollectedOffline,
    int? noOfRejectedPIS,
  }) {
    return PISDetailsEntity(
        status: status ?? this.status,
        paymentMode: paymentMode ?? this.paymentMode,
        totalAmount: totalAmount ?? this.totalAmount,
        payInSlipNo: payInSlipNo ?? this.payInSlipNo,
        pisCreationDate: pisCreationDate ?? this.pisCreationDate,
        placeOfDeposit: placeOfDeposit ?? this.placeOfDeposit,
        branchOfDeposit: branchOfDeposit ?? this.branchOfDeposit,
        reasonType: reasonType ?? this.reasonType,
        reason: reason ?? this.reason,
        receiptDataEntity: receiptDataEntity ?? this.receiptDataEntity,
        listAckPisEntity: listAckPisEntity ?? this.listAckPisEntity,
        branchName: branchName ?? this.branchName,
        branchCode: branchCode ?? this.branchCode,
        bankDetailEntity: bankDetailEntity ?? this.bankDetailEntity,
        isCashCollectedOffline:
            isCashCollectedOffline ?? this.isCashCollectedOffline,
        tcCode: tcCode ?? this.tcCode,
        noOfRejectedPIS: noOfRejectedPIS ?? this.noOfRejectedPIS);
  }

  final String? payInSlipNo;
  final String? status;
  final String? pisCreationDate;
  final double? totalAmount;
  final String? paymentMode;
  final String? placeOfDeposit;
  final String? branchOfDeposit;
  final String? reason;
  final String? reasonType;
  final String? branchName;
  final String? branchCode;
  final String? tcCode;

  bool? isCashCollectedOffline;
  final List<ReceiptDataEntity>? receiptDataEntity;
  List<AckPisEntity>? listAckPisEntity;
  MappedBankDetailEntity? bankDetailEntity;
  int? noOfRejectedPIS;

  PISDetailsEntity(
      {this.payInSlipNo,
      this.status,
      this.placeOfDeposit,
      this.branchOfDeposit,
      this.paymentMode,
      this.totalAmount,
      this.pisCreationDate,
      this.receiptDataEntity,
      this.reason,
      this.reasonType,
      this.listAckPisEntity,
      this.branchName,
      this.branchCode,
      this.bankDetailEntity,
      this.isCashCollectedOffline,
      this.tcCode,
      this.noOfRejectedPIS});

  @override
  List<Object?> get props => [
        payInSlipNo,
        status,
        pisCreationDate,
        totalAmount,
        paymentMode,
        placeOfDeposit,
        branchOfDeposit,
        receiptDataEntity,
        reasonType,
        reason,
        listAckPisEntity,
        branchName,
        branchCode,
        bankDetailEntity,
        isCashCollectedOffline,
        tcCode,
        noOfRejectedPIS
      ];
}
