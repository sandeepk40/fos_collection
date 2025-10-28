import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "sme_landing_page_response_model.g.dart";

@JsonSerializable()
class SmeLandingPageResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late SmeDashboard? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  SmeLandingPageResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory SmeLandingPageResponseModel.fromJson(Map<String, dynamic> json) =>
      _$SmeLandingPageResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$SmeLandingPageResponseModelToJson(this);
}

@JsonSerializable()
class SmeDashboard {
  @JsonKey(name: "customercontacted", defaultValue: "0")
  String? customerContacted;
  @JsonKey(name: "visits", defaultValue: "0")
  String? customerVisited;
  @JsonKey(name: "ptptaken", defaultValue: "0")
  String? ptpCount;
  @JsonKey(name: "brokenptp", defaultValue: "0")
  String? brokenPtp;
  @JsonKey(name: "ptpdue", defaultValue: "0")
  String? ptpDue;
  @JsonKey(name: "overallcase", defaultValue: "0")
  String? overallCase;

  SmeDashboard({
    this.customerContacted,
    this.customerVisited,
    this.ptpCount,
    this.ptpDue,
    this.brokenPtp,
    this.overallCase,
  });

  factory SmeDashboard.fromJson(Map<String, dynamic> json) =>
      _$SmeDashboardFromJson(json);

  Map<String, dynamic> toJson() => _$SmeDashboardToJson(this);
}
