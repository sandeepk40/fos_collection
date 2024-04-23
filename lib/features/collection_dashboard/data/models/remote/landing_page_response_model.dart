import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

import "../../../../common/collection_summary/domain/model/json_date_time_converter.dart";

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
  @JsonKey(name: "dataStatus")
  String? dataStatus;
  @JsonKey(name: "last_synced")
  DateTime? lastSynced;
  IncentiveThisMonth? incentiveThisMonth;
  @JsonKey(name: "performance", defaultValue: {})
  Map<String, num?>? performance;
  @JsonKey(name: "myTasks", defaultValue: {})
  Map<String, num?>? myTasks;
  @JsonKey(name: "collectionSummary")
  CollectionSummary? collectionSummary;

  CollectionDashboard({
    this.dataStatus,
    this.lastSynced,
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
  @JsonKey(name: "xoxodayIncentive", defaultValue: 0.0)
  num? xoxodayIncentive;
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
@DateTimeConverter()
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

  @JsonKey(name: "totalCollectionMtd", defaultValue: -1)
  num? totalCollectionMtd;
  @JsonKey(name: "cashDDChkCollectionMtd", defaultValue: -1)
  num? cashDDChkCollectionMtd;
  @JsonKey(name: "digitalCollectionMtd", defaultValue: -1)
  num? digitalCollectionMtd;
  @JsonKey(name: "cashInHandMtd", defaultValue: -1)
  num? cashInHandMtd;
  @JsonKey(name: "totalCollectionFtd", defaultValue: -1)
  num? totalCollectionFtd;
  @JsonKey(name: "cashDDChkCollectionFtd", defaultValue: -1)
  num? cashDDChkCollectionFtd;
  @JsonKey(name: "digitalCollectionFtd", defaultValue: -1)
  num? digitalCollectionFtd;
  @JsonKey(name: "cashInHandFtd", defaultValue: -1)
  num? cashInHandFtd;
  ActivityDetails? activityDetails;


  factory CollectionSummary.fromJson(Map<String, dynamic> json) =>
      _$CollectionSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$CollectionSummaryToJson(this);
}

@JsonSerializable()
class ActivityDetails {
  @JsonKey(name: "customerContactedMtd")
  num? customerContactedMtd;
  @JsonKey(name: "customerVisitedMtd")
  num? customerVisitedMtd;
  @JsonKey(name: "receiptsIssuedMtd")
  num? receiptsIssuedMtd;
  @JsonKey(name: "ptpCountMtd")
  num? ptpCountMtd;
  @JsonKey(name: "ptpDuevsBrokenMtd", defaultValue: "")
  String? ptpDuevsBrokenMtd;
  @JsonKey(name: "threePlusBrokenPtpMtd")
  num? threePlusBrokenPtpMtd;
  @JsonKey(name: "employeesLogedInMTD", defaultValue: "")
  String? employeesLoggedInMtd;

  @JsonKey(name: "customerContactedFtd")
  num? customerContactedFtd;
  @JsonKey(name: "customerVisitedFtd")
  num? customerVisitedFtd;
  @JsonKey(name: "receiptsIssuedFtd")
  num? receiptsIssuedFtd;
  @JsonKey(name: "ptpCountFtd")
  num? ptpCountFtd;
  @JsonKey(name: "ptpDuevsBrokenFtd", defaultValue: "")
  String? ptpDuevsBrokenFtd;
  @JsonKey(name: "threePlusBrokenPtpFtd")
  num? threePlusBrokenPtpFtd;
  @JsonKey(name: "employeesLogedInFTD", defaultValue: "")
  String? employeesLoggedInFtd;

  ActivityDetails(
      {this.customerContactedMtd,
      this.customerVisitedMtd,
      this.receiptsIssuedMtd,
      this.ptpCountMtd,
      this.ptpDuevsBrokenMtd,
      this.threePlusBrokenPtpMtd,
      this.employeesLoggedInMtd,
      this.customerContactedFtd,
      this.customerVisitedFtd,
      this.receiptsIssuedFtd,
      this.ptpCountFtd,
      this.ptpDuevsBrokenFtd,
      this.threePlusBrokenPtpFtd,
      this.employeesLoggedInFtd});

  factory ActivityDetails.fromJson(Map<String, dynamic> json) =>
      _$ActivityDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ActivityDetailsToJson(this);
}
