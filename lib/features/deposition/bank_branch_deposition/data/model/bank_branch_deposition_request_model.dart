import "package:json_annotation/json_annotation.dart";

import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
part "bank_branch_deposition_request_model.g.dart";

@JsonSerializable(explicitToJson: true)
class BankBranchDepositionRequestModel {
  String? pisNumber;
  double? pisAmount;
  int? totalNoOfReceipts;
  String? paymentMode;
  String? placeOfDeposit;
  String? branchName;
  String? branchCode;
  String? tcCode;
  int? bankCode;
  String? longitude;
  String? latitude;
  String? custName;
  String? execBranchCode;
  List<ReceiptDetailsRequestModel>? receiptDetails;
  String? acknowledgementSlip;

  BankBranchDepositionRequestModel(
      {this.pisNumber,
      this.pisAmount,
      this.totalNoOfReceipts,
      this.paymentMode,
      this.placeOfDeposit,
      this.branchName,
      this.branchCode,
      this.tcCode,
      this.bankCode,
      this.longitude,
      this.latitude,
      this.custName,
      this.receiptDetails,
      this.acknowledgementSlip,
      this.execBranchCode});

  factory BankBranchDepositionRequestModel.fromJson(
          Map<String, dynamic> json) =>
      _$BankBranchDepositionRequestModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$BankBranchDepositionRequestModelToJson(this);
}

@JsonSerializable()
class ReceiptDetailsRequestModel {
  String? receiptNo;
  String? hpaNo;
  double? receiptAmount;
  String? receiptDate;
  String? customerName;
  String? branch;
  String? accountType;

  ReceiptDetailsRequestModel(
      {this.receiptNo,
      this.hpaNo,
      this.receiptAmount,
      this.receiptDate,
      this.customerName,
      this.branch,
      this.accountType});
  factory ReceiptDetailsRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ReceiptDetailsRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReceiptDetailsRequestModelToJson(this);
}
