import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "submit_claims_response_model.g.dart";

@JsonSerializable()
class SubmitClaimsResponseModel {

  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late String? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SubmitClaimsResponseModel({
    this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory SubmitClaimsResponseModel.fromJson(
      Map<String, dynamic> json) =>
      _$SubmitClaimsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SubmitClaimsResponseModelToJson(this);
}
