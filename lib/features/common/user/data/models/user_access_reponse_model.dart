import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "user_access_reponse_model.g.dart";

@JsonSerializable()
class UserAccessResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late Data? data;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  UserAccessResponseModel({
    required this.status,
    required this.data,
    this.errorResponse,
  });

  factory UserAccessResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UserAccessResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserAccessResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "userId", defaultValue: "")
  late String? userId;

  @JsonKey(name: "isLmsActive", defaultValue: true)
  late bool? isLmsActive;

  @JsonKey(name: "isFinnoneActive", defaultValue: true)
  late bool? isFinnoneActive;

  Data({
    required this.userId,
    required this.isLmsActive,
    required this.isFinnoneActive,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}
