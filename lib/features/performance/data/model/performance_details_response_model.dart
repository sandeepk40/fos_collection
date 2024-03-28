import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "performance_details_response_model.g.dart";

@JsonSerializable()
class PerformanceDetailsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late PerformanceData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  PerformanceDetailsResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory PerformanceDetailsResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$PerformanceDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PerformanceDetailsResponseModelToJson(this);
}

@JsonSerializable()
class PerformanceData {
  @JsonKey(name: "reporteePerformanceData",defaultValue: [])
  late List<Map<String, dynamic>>? reporteesPerformanceList;

  @JsonKey(name: "totalContactCount", defaultValue: 0)
  late int? totalContactCount;

  PerformanceData({
    this.reporteesPerformanceList,
    this.totalContactCount
  });

  factory PerformanceData.fromJson(
      Map<String, dynamic> json) =>
      _$PerformanceDataFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PerformanceDataToJson(this);
}



