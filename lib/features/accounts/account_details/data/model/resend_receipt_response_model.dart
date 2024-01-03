import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
//part "resend_receipt_request_model.g.dart";

@JsonSerializable()
class ResendReceiptResponseModel {
  @JsonKey(name: "StatusCode", defaultValue: "")
  late String status;

  @JsonKey(name: "Result")
  late String? result;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  ResendReceiptResponseModel({
    required this.status,
    required this.result,
    this.errorCode = "",
    this.errorResponse,
  });

  // factory ResendReceiptResponseModel.fromJson(Map<String, dynamic> json) =>
  //     _$ResendReceiptResponseModelFromJson(json);
  //
  // Map<String, dynamic> toJson() => _$ResendReceiptResponseModelToJson(this);
}