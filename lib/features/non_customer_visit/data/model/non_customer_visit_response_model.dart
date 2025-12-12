import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "non_customer_visit_response_model.g.dart";

@JsonSerializable(includeIfNull: false)
class NonCustomerVisitResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late NonCustomerVisitData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  NonCustomerVisitResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory NonCustomerVisitResponseModel.fromJson(Map<String, dynamic> json) =>
      _$NonCustomerVisitResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$NonCustomerVisitResponseModelToJson(this);
}

@JsonSerializable()
class NonCustomerVisitData {
  final String message;

  NonCustomerVisitData({required this.message});

  factory NonCustomerVisitData.fromJson(Map<String, dynamic> json) =>
      _$NonCustomerVisitDataFromJson(json);

  Map<String, dynamic> toJson() => _$NonCustomerVisitDataToJson(this);
}
