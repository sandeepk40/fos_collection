import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "emandate_response_model.g.dart";

@JsonSerializable()
class EMandateResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late String? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  EMandateResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory EMandateResponseModel.fromJson(Map<String, dynamic> json) =>
      _$EMandateResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$EMandateResponseModelToJson(this);
}
