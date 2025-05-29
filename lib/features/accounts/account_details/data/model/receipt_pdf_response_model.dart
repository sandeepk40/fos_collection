import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "receipt_pdf_response_model.g.dart";

@JsonSerializable()
class ReceiptPDFResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late ReceiptPDFData? receiptPDFData;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ReceiptPDFResponseModel({
    required this.status,
    required this.receiptPDFData,
    this.errorCode = "",
    this.errorResponse,
  });

  factory ReceiptPDFResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ReceiptPDFResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReceiptPDFResponseModelToJson(this);
}

@JsonSerializable()
class ReceiptPDFData {
  @JsonKey(name: "preSignedUrl", defaultValue: "")
  late String preSignedUrl;

  ReceiptPDFData({
    required this.preSignedUrl,
  });

  factory ReceiptPDFData.fromJson(Map<String, dynamic> json) =>
      _$ReceiptPDFDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReceiptPDFDataToJson(this);
}
