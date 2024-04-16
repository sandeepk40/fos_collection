import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "add_contact_response_model.g.dart";

@JsonSerializable()
class AddContactResponseModel {
  @JsonKey(name: "status")
  String status;
  @JsonKey(name: "data")
  Data? data;
  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  AddContactResponseModel(
      {required this.status, this.data, this.errorResponse});

  factory AddContactResponseModel.fromJson(Map<String, dynamic> json) =>
      _$AddContactResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddContactResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "success")
  String? success;
  @JsonKey(name: "statusCode")
  String? statusCode;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "result")
  Result? result;

  Data({
    this.success,
    this.statusCode,
    this.message,
    this.result,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Result {
  @JsonKey(name: "statusMessage")
  String? statusMessage;

  Result({
    this.statusMessage,
  });

  factory Result.fromJson(Map<String, dynamic> json) => _$ResultFromJson(json);

  Map<String, dynamic> toJson() => _$ResultToJson(this);
}
