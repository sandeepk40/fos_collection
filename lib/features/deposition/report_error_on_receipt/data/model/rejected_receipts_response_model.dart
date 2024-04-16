import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "rejected_receipts_response_model.g.dart";

@JsonSerializable()
class RejectedReceiptsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late List<RejectedReceiptData>? rejectedReceiptsData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  RejectedReceiptsResponseModel({
    required this.status,
    required this.rejectedReceiptsData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory RejectedReceiptsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RejectedReceiptsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RejectedReceiptsResponseModelToJson(this);
}

@JsonSerializable()
class RejectedReceiptData {
  @JsonKey(name: "loanAccountNumber", defaultValue: "")
  late String? loanAccountNumber;

  @JsonKey(name: "customerName", defaultValue: "")
  late String? customerName;

  @JsonKey(name: "paymentMode", defaultValue: "")
  late String? paymentMode;

  @JsonKey(name: "receiptNo", defaultValue: "")
  late String? receiptNo;

  @JsonKey(name: "receiptAmount", defaultValue: 0.0)
  late double? receiptAmount;

  @JsonKey(name: "allocationUser", defaultValue: "")
  late String? allocationUser;

  @JsonKey(name: "clusterId", defaultValue: "")
  late String? clusterId;

  @JsonKey(name: "payInSlipNo", defaultValue: "")
  late String? payInSlipNo;

  @JsonKey(name: "handOverStatus", defaultValue: "")
  late String? handOverStatus;

  @JsonKey(name: "receiptDate", defaultValue: "")
  late String? receiptDate;

  @JsonKey(name: "accountType", defaultValue: "")
  late String? accountType;

  @JsonKey(name: "branch", defaultValue: "")
  late String? branch;

  RejectedReceiptData(
      {this.receiptNo,
      this.receiptAmount,
      this.receiptDate,
      this.customerName,
      this.accountType,
      this.branch,
      this.paymentMode,
      this.loanAccountNumber,
      this.payInSlipNo,
      this.handOverStatus,
      this.clusterId,
      this.allocationUser});

  factory RejectedReceiptData.fromJson(Map<String, dynamic> json) =>
      _$RejectedReceiptDataFromJson(json);

  Map<String, dynamic> toJson() => _$RejectedReceiptDataToJson(this);
}
