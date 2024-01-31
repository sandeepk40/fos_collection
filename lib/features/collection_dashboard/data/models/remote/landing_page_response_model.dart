import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "landing_page_response_model.g.dart";

@JsonSerializable()
class LandingPageResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late CollectionDashboard? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  LandingPageResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory LandingPageResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LandingPageResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$LandingPageResponseModelToJson(this);
}

@JsonSerializable()
class CollectionDashboard {
  IncentiveThisMonth? incentiveThisMonth;
  @JsonKey(name: "performance", defaultValue: {})
  Map<String, num?>? performance;
  @JsonKey(name: "myTasks", defaultValue: {})
  Map<String, num?>? myTasks;
  @JsonKey(name:"collectionSummary")
  CollectionSummary? collectionSummary;

  CollectionDashboard({
    this.incentiveThisMonth,
    this.performance,
    this.myTasks,
    this.collectionSummary,
  });

  factory CollectionDashboard.fromJson(Map<String, dynamic> json) =>
      _$CollectionDashboardFromJson(json);

  Map<String, dynamic> toJson() => _$CollectionDashboardToJson(this);
}

@JsonSerializable()
class IncentiveThisMonth {
  @JsonKey(name: "xoxodayIncentive", defaultValue: "0.0")
  String? xoxodayIncentive;
  @JsonKey(name: "xoxodayUrl", defaultValue: "")
  String? xoxodayUrl;

  IncentiveThisMonth({
    this.xoxodayIncentive,
    this.xoxodayUrl,
  });

  factory IncentiveThisMonth.fromJson(Map<String, dynamic> json) =>
      _$IncentiveThisMonthFromJson(json);

  Map<String, dynamic> toJson() => _$IncentiveThisMonthToJson(this);
}

@JsonSerializable()
class CollectionSummary {
  CollectionSummary({
    this.totalCollectionMtd,
    this.cashDDChkCollectionMtd,
    this.digitalCollectionMtd,
    this.totalCollectionFtd,
    this.cashDDChkCollectionFtd,
    this.digitalCollectionFtd,
    this.activityDetails,
  });

  @JsonKey(name: "totalCollectionMtd", defaultValue: 0.0)
  num? totalCollectionMtd;
  @JsonKey(name: "cashDDChkCollectionMtd", defaultValue: 0.0)
  num? cashDDChkCollectionMtd;
  @JsonKey(name: "digitalCollectionMtd", defaultValue: 0.0)
  num? digitalCollectionMtd;
  @JsonKey(name: "totalCollectionFtd", defaultValue: 0.0)
  num? totalCollectionFtd;
  @JsonKey(name: "cashDDChkCollectionFtd", defaultValue: 0.0)
  num? cashDDChkCollectionFtd;
  @JsonKey(name: "digitalCollectionFtd", defaultValue: 0.0)
  num? digitalCollectionFtd;
  ActivityDetails? activityDetails;

  factory CollectionSummary.fromJson(Map<String, dynamic> json) =>
      _$CollectionSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$CollectionSummaryToJson(this);

}

@JsonSerializable()
class ActivityDetails {
  @JsonKey(name: "customerContactedMtd", defaultValue: 0.0)
  num? customerContactedMtd;
  @JsonKey(name: "customerVisitedMtd", defaultValue: 0.0)
  num? customerVisitedMtd;
  @JsonKey(name: "receiptsIssuedMtd", defaultValue: 0.0)
  num? receiptsIssuedMtd;
  @JsonKey(name: "ptpCountMtd", defaultValue: 0.0)
  num? ptpCountMtd;
  @JsonKey(name: "ptpDuevsBrokenMtd", defaultValue: "")
  String? ptpDuevsBrokenMtd;
  @JsonKey(name: "customerContactedFtd", defaultValue: 0.0)
  num? customerContactedFtd;
  @JsonKey(name: "customerVisitedFtd", defaultValue: 0.0)
  num? customerVisitedFtd;
  @JsonKey(name: "receiptsIssuedFtd", defaultValue: 0.0)
  num? receiptsIssuedFtd;
  @JsonKey(name: "ptpCountFtd", defaultValue: 0.0)
  num? ptpCountFtd;
  @JsonKey(name: "ptpDuevsBrokenFtd", defaultValue: "")
  String? ptpDuevsBrokenFtd;

  ActivityDetails({
    this.customerContactedMtd,
    this.customerVisitedMtd,
    this.receiptsIssuedMtd,
    this.ptpCountMtd,
    this.ptpDuevsBrokenMtd,
    this.customerContactedFtd,
    this.customerVisitedFtd,
    this.receiptsIssuedFtd,
    this.ptpCountFtd,
    this.ptpDuevsBrokenFtd,
  });

  factory ActivityDetails.fromJson(Map<String, dynamic> json) =>
      _$ActivityDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ActivityDetailsToJson(this);
}
