import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "resend_receipt_response_model.g.dart";

@JsonSerializable()
class ResendReceiptResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  ResendReceiptResponseModel({
    required this.status,
    this.errorCode,
    this.errorResponse,
  });

  factory ResendReceiptResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ResendReceiptResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResendReceiptResponseModelToJson(this);
}
