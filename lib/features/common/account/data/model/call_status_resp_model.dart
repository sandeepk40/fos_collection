import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "call_status_resp_model.g.dart";

@JsonSerializable()
class CallStatusResponseModel {
  @JsonKey(name: "status")
  late String? status;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  @JsonKey(name: "data")
  late CallStatusDetailsResponseModel? data;

  CallStatusResponseModel({
    this.status,
    this.data,
    this.errorResponse,
  });

  factory CallStatusResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CallStatusResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CallStatusResponseModelToJson(this);
}

@JsonSerializable()
class CallStatusDetailsResponseModel {
  String? message;
  String? status;
  String? call_id;

  CallStatusDetailsResponseModel({this.message, this.status, this.call_id});

  factory CallStatusDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$CallStatusDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$CallStatusDetailsResponseModelToJson(this);
}
