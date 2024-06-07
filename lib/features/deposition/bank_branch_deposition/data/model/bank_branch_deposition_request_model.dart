import "package:json_annotation/json_annotation.dart";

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
  String? longitude;
  String? latitude;
  String? custName;
  String? reason;
  String? reasonType;
  bool? isRectify;
  List<String>? cancelPisNumbers;
  List<ReceiptDetailsRequestModel>? receiptDetails;
  List<AckSlipModel>? ackSlips;
  String? bankCode;
  String? tcCode;
  String? execBranchCode;
  List<BankBranchAdjustedReceiptRequestModel>? toBeAdjustedReceipts;

  BankBranchDepositionRequestModel(
      {this.pisNumber,
      this.pisAmount,
      this.totalNoOfReceipts,
      this.paymentMode,
      this.placeOfDeposit,
      this.branchName,
      this.branchCode,
      this.longitude,
      this.latitude,
      this.custName,
      this.receiptDetails,
      this.ackSlips,
      this.reason,
      this.reasonType,
      this.isRectify,
      this.cancelPisNumbers,
      this.execBranchCode,
      this.bankCode,
      this.tcCode});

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
  String? status;

  ReceiptDetailsRequestModel(
      {this.receiptNo,
      this.hpaNo,
      this.receiptAmount,
      this.receiptDate,
      this.customerName,
      this.branch,
      this.accountType,
      this.status});
  factory ReceiptDetailsRequestModel.fromJson(Map<String, dynamic> json) =>
      _$ReceiptDetailsRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReceiptDetailsRequestModelToJson(this);
}

@JsonSerializable()
class AckSlipModel {
  String? acknowledgementSlip;
  String? ackName;
  String? ackIndex;

  AckSlipModel({this.acknowledgementSlip, this.ackName, this.ackIndex});
  factory AckSlipModel.fromJson(Map<String, dynamic> json) =>
      _$AckSlipModelFromJson(json);

  Map<String, dynamic> toJson() => _$AckSlipModelToJson(this);
}

@JsonSerializable()
class BankBranchAdjustedReceiptRequestModel {
  String? receiptNo;
  double? receiptAmount;

  BankBranchAdjustedReceiptRequestModel({
    this.receiptNo,
    this.receiptAmount,
  });
  factory BankBranchAdjustedReceiptRequestModel.fromJson(
          Map<String, dynamic> json) =>
      _$BankBranchAdjustedReceiptRequestModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$BankBranchAdjustedReceiptRequestModelToJson(this);
}
