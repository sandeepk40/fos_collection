import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

import "../../../pis_details/data/model/pis_details_response_model.dart";
part "deposition_response_model.g.dart";

@JsonSerializable()
class DepositionResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late DepositionData? depositionData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  DepositionResponseModel({
    required this.status,
    required this.depositionData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory DepositionResponseModel.fromJson(Map<String, dynamic> json) =>
      _$DepositionResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$DepositionResponseModelToJson(this);
}

@JsonSerializable()
class DepositionData {
  @JsonKey(name: "unbatchedPayments")
  late UnbatchedDepositionData? unbatchedPayments;

  @JsonKey(name: "rejectedPis")
  late PISData? rejectedPis;

  DepositionData({this.unbatchedPayments, this.rejectedPis});

  factory DepositionData.fromJson(Map<String, dynamic> json) =>
      _$DepositionDataFromJson(json);

  Map<String, dynamic> toJson() => _$DepositionDataToJson(this);
}

@JsonSerializable()
class UnbatchedDepositionData {
  @JsonKey(name: "cashOnline", defaultValue: [])
  late List<ReceiptData>? cashOnlineList;

  @JsonKey(name: "totalOnlineCashAmount", defaultValue: 0.0)
  late double? totalOnlineCashAmount;

  @JsonKey(name: "totalOnlineCashReceipts", defaultValue: 0)
  late int? totalOnlineCashReceipts;

  @JsonKey(name: "cashOffline", defaultValue: [])
  late List<ReceiptData>? cashOfflineList;

  @JsonKey(name: "totalOfflineCashAmount", defaultValue: 0.0)
  late double? totalOfflineCashAmount;

  @JsonKey(name: "totalOfflineCashReceipts", defaultValue: 0)
  late int? totalOfflineCashReceipts;

  @JsonKey(name: "cheque", defaultValue: [])
  late List<ReceiptData>? chequeList;

  @JsonKey(name: "totalChequeAmount", defaultValue: 0.0)
  late double? totalChequeAmount;

  @JsonKey(name: "totalChequeReceipts", defaultValue: 0)
  late int? totalChequeReceipts;

  @JsonKey(name: "dd", defaultValue: [])
  late List<ReceiptData>? dDList;

  @JsonKey(name: "totalDDAmount", defaultValue: 0.0)
  late double? totalDDAmount;

  @JsonKey(name: "totalDDReceipts", defaultValue: 0)
  late int? totalDDReceipts;

  UnbatchedDepositionData(
      {this.cashOnlineList,
      this.cashOfflineList,
      this.totalOfflineCashAmount,
      this.totalOfflineCashReceipts,
      this.totalOnlineCashAmount,
      this.totalOnlineCashReceipts,
      this.chequeList,
      this.totalChequeAmount,
      this.totalChequeReceipts,
      this.dDList,
      this.totalDDAmount,
      this.totalDDReceipts});

  factory UnbatchedDepositionData.fromJson(Map<String, dynamic> json) =>
      _$UnbatchedDepositionDataFromJson(json);

  Map<String, dynamic> toJson() => _$UnbatchedDepositionDataToJson(this);
}

@JsonSerializable()
class ReceiptData {
  @JsonKey(name: "receiptNo", defaultValue: "")
  late String? receiptNo;

  @JsonKey(name: "hpaNo", defaultValue: "")
  late String? hpaNo;

  @JsonKey(name: "receiptAmount", defaultValue: 0.0)
  late double? receiptAmount;

  @JsonKey(name: "receiptDate", defaultValue: "")
  late String? receiptDate;

  @JsonKey(name: "customerName", defaultValue: "")
  late String? customerName;

  @JsonKey(name: "accountType", defaultValue: "")
  late String? accountType;

  @JsonKey(name: "branch", defaultValue: "")
  late String? branch;

  @JsonKey(name: "errorReportedDate", defaultValue: "")
  late String? errorReportedDate;

  @JsonKey(name: "hasError", defaultValue: false)
  late bool? hasError;

  ReceiptData(
      {this.receiptNo,
      this.hpaNo,
      this.receiptAmount,
      this.receiptDate,
      this.customerName,
      this.accountType,
      this.branch,
      this.hasError,
      this.errorReportedDate});

  factory ReceiptData.fromJson(Map<String, dynamic> json) =>
      _$ReceiptDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReceiptDataToJson(this);
}
