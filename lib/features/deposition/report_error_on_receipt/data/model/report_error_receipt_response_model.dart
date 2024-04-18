import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "report_error_receipt_response_model.g.dart";

@JsonSerializable()
class ReportErrReceiptResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late List<ReceiptData>? receiptData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  ReportErrReceiptResponseModel({
    required this.status,
    required this.receiptData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory ReportErrReceiptResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ReportErrReceiptResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportErrReceiptResponseModelToJson(this);
}

@JsonSerializable()
class ReceiptData {
  @JsonKey(name: "receiptNo")
  late String receiptNo;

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

  @JsonKey(name: "errorReportedDate", defaultValue: "")
  late String? errorReportedDate;

  @JsonKey(name: "hasError", defaultValue: false)
  late bool? hasError;

  @JsonKey(name: "hpaNo", defaultValue: "")
  late String? hpaNo;

  ReceiptData(
      {required this.receiptNo,
      this.receiptAmount,
      this.customerName,
      this.paymentMode,
      this.hpaNo,
      this.branch,
      this.accountType,
      this.receiptDate,
      this.errorReportedDate,
      this.hasError});

  factory ReceiptData.fromJson(Map<String, dynamic> json) =>
      _$ReceiptDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReceiptDataToJson(this);
}
