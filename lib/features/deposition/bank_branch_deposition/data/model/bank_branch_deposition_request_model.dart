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
  List<BankDetailsWithAckSlipModel>? bankDetailsWithAckSlip;
  String? execBranchCode;

  BankBranchDepositionRequestModel({
    this.pisNumber,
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
    this.bankDetailsWithAckSlip,
    this.reason,
    this.reasonType,
    this.isRectify,
    this.cancelPisNumbers,
    this.execBranchCode,
  });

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
class BankDetailsWithAckSlipModel {
  String? branchName;
  int? bankCode;
  String? tcCode;
  String? acknowledgementSlip;
  String? acknowledgementSlipName;

  BankDetailsWithAckSlipModel(
      {this.branchName,
      this.bankCode,
      this.tcCode,
      this.acknowledgementSlip,
      this.acknowledgementSlipName});
  factory BankDetailsWithAckSlipModel.fromJson(Map<String, dynamic> json) =>
      _$BankDetailsWithAckSlipModelFromJson(json);

  Map<String, dynamic> toJson() => _$BankDetailsWithAckSlipModelToJson(this);
}
