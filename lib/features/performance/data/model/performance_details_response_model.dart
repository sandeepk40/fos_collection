import "dart:ffi";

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
  @JsonKey(name: "reporteePerformanceData")
  late List<PerformanceMetrics>? reporteesPerformanceMatrix;

  @JsonKey(name: "totalContactCount", defaultValue: 0)
  late int? totalContactCount;

  PerformanceData({
    this.reporteesPerformanceMatrix,
    this.totalContactCount
  });

  factory PerformanceData.fromJson(
      Map<String, dynamic> json) =>
      _$PerformanceDataFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PerformanceDataToJson(this);
}

@JsonSerializable()
class PerformanceMetrics {
  @JsonKey(name: "sapCode", defaultValue: "")
  late String? sapCode;

  @JsonKey(name: "reporteeName", defaultValue: "")
  late String? reporteeName;

  @JsonKey(name: "contractCount", defaultValue: 0)
  late int? contractCount;

  @JsonKey(name: "collectionEfficiencyPercent", defaultValue: 0)
  late int? collectionEfficiencyPercent;

  @JsonKey(name: "cdEfficiencyPercent", defaultValue: 0)
  late int? cdEfficiencyPercent;

  @JsonKey(name: "fwdFlowPercent", defaultValue: 0)
  late int? fwdFlowPercent;

  @JsonKey(name: "is30Plus6Mob", defaultValue: 0)
  late int? is30Plus6Mob;

  @JsonKey(name: "pnpaCount", defaultValue: 0)
  late int? pnpaCount;

  @JsonKey(name: "nilOdPercent", defaultValue: 0)
  late int? nilOdPercent;

  @JsonKey(name: "earlyDeliqPercent", defaultValue: 0)
  late int? earlyDeliqPercent;

  @JsonKey(name: "ageing0PerfPercent", defaultValue: 0)
  late int? ageing0PerfPercent;

  @JsonKey(name: "npaResolutionPercent", defaultValue: 0)
  late int? npaResolutionPercent;

  @JsonKey(name: "bdBook", defaultValue: 0)
  late int? bdBook;

  @JsonKey(name: "amountCollected", defaultValue: 0.0)
  late double? amountCollected;

  @JsonKey(name: "incentive", defaultValue: 0.0)
  late double? incentive;

  @JsonKey(name: "ageing1FFPercent", defaultValue: 0)
  late int? ageing1FFPercent;

  @JsonKey(name: "ageing2FFPercent", defaultValue: 0)
  late int? ageing2FFPercent;

  @JsonKey(name: "ageing3FFPercent", defaultValue: 0)
  late int? ageing3FFPercent;

  PerformanceMetrics({
    this.sapCode,
    this.reporteeName,
    this.collectionEfficiencyPercent,
    this.cdEfficiencyPercent,
    this.fwdFlowPercent,
    this.is30Plus6Mob,
    this.pnpaCount,
    this.nilOdPercent,
    this.earlyDeliqPercent,
    this.ageing0PerfPercent,
    this.npaResolutionPercent,
    this.bdBook,
    this.amountCollected,
    this.incentive,
    this.ageing1FFPercent,
    this.ageing2FFPercent,
    this.ageing3FFPercent
  });

  factory PerformanceMetrics.fromJson(Map<String, dynamic> json) =>
      _$PerformanceMetricsFromJson(json);

  Map<String, dynamic> toJson() => _$PerformanceMetricsToJson(this);
}

