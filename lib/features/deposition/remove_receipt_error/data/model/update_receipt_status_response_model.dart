import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "update_receipt_status_response_model.g.dart";

@JsonSerializable()
class UpdateReceiptStatusResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late String data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  UpdateReceiptStatusResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory UpdateReceiptStatusResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$UpdateReceiptStatusResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$UpdateReceiptStatusResponseModelToJson(this);
}
