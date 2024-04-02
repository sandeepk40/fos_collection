import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "online_call_response_model.g.dart";

@JsonSerializable()
class OnlineCallResponseModel {
  @JsonKey(name: "status")
  late String? status;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;
  @JsonKey(name: "data")
  late Data? data;

  OnlineCallResponseModel({
    this.status,
    this.data,
    this.errorResponse,
  });

  factory OnlineCallResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OnlineCallResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$OnlineCallResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  String? message;
  String? status;

  @JsonKey(name: "call_id")
  String? callId;

  Data({this.message, this.status, this.callId});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
