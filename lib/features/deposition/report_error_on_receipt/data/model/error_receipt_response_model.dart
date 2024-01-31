import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "error_receipt_response_model.g.dart";

@JsonSerializable()
class ErrorReceiptResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late ErrorReceiptData? errorReceiptData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  ErrorReceiptResponseModel({
    required this.status,
    required this.errorReceiptData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory ErrorReceiptResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ErrorReceiptResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorReceiptResponseModelToJson(this);
}

@JsonSerializable()
class ErrorReceiptData {
  @JsonKey(name: "receiptNo", defaultValue: "")
  late String? receiptNo;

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

  @JsonKey(name: "paymentMode", defaultValue: "")
  late String? paymentMode;

  @JsonKey(name: "hpaNo", defaultValue: "")
  late String? hpaNo;

  ErrorReceiptData(
      {this.receiptNo,
      this.receiptAmount,
      this.receiptDate,
      this.customerName,
      this.accountType,
      this.branch,
      this.paymentMode,
      this.hpaNo});

  factory ErrorReceiptData.fromJson(Map<String, dynamic> json) =>
      _$ErrorReceiptDataFromJson(json);

  Map<String, dynamic> toJson() => _$ErrorReceiptDataToJson(this);
}
