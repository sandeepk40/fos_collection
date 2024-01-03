import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "supervisor_visit_response_model.g.dart";

@JsonSerializable(explicitToJson: true)
class SuperVisorVisitResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late SuperVisorVisitResponseData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SuperVisorVisitResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory SuperVisorVisitResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SuperVisorVisitResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SuperVisorVisitResponseModelToJson(this);
}

@JsonSerializable()
class SuperVisorVisitResponseData {
  @JsonKey(name: "status", defaultValue: "")
  String? status;

  SuperVisorVisitResponseData({this.status});

  factory SuperVisorVisitResponseData.fromJson(Map<String, dynamic> json) =>
      _$SuperVisorVisitResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$SuperVisorVisitResponseDataToJson(this);
}
