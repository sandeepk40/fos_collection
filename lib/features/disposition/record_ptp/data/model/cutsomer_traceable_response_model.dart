import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "cutsomer_traceable_response_model.g.dart";

@JsonSerializable(explicitToJson: true)
class CustomerTraceableResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late String? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  CustomerTraceableResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory CustomerTraceableResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CustomerTraceableResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CustomerTraceableResponseModelToJson(this);
}
