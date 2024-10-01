import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "cancel_pis_response_model.g.dart";

@JsonSerializable()
class CancelPayInSlipResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late String data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  CancelPayInSlipResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory CancelPayInSlipResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CancelPayInSlipResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CancelPayInSlipResponseModelToJson(this);
}
