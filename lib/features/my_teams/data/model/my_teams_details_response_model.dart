import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

import "../../../common/collection_summary/domain/model/json_date_time_converter.dart";

part "my_teams_details_response_model.g.dart";

@JsonSerializable()
class MyTeamsDetailsResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String status;

  @JsonKey(name: "data")
  late MyTeamsActivityData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorMessages")
  ErrorResponse? errorResponse;

  MyTeamsDetailsResponseModel({
    required this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory MyTeamsDetailsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MyTeamsDetailsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MyTeamsDetailsResponseModelToJson(this);
}

@JsonSerializable()
@DateTimeConverter()
class MyTeamsActivityData {
  @JsonKey(name: "dataStatus")
  late String dataStatus;
  @JsonKey(name: "last_synced")
  late DateTime? lastSynced;
  @JsonKey(name: "FTD")
  CollectionMetricItemResponse? ftd;
  @JsonKey(name: "MTD")
  CollectionMetricItemResponse? mtd;

  MyTeamsActivityData({
    required this.dataStatus,
    required this.lastSynced,
    required this.ftd,
    required this.mtd,
  });

  factory MyTeamsActivityData.fromJson(Map<String, dynamic> json) =>
      _$MyTeamsActivityDataFromJson(json);

  Map<String, dynamic> toJson() => _$MyTeamsActivityDataToJson(this);
}

@JsonSerializable()
class CollectionMetricItemResponse {
  @JsonKey(name: "collectionSummary")
  CollectionSummary collectionSummary;
  @JsonKey(name: "activityDetails")
  ActivityDetails activityDetails;

  CollectionMetricItemResponse({
    required this.collectionSummary,
    required this.activityDetails,
  });

  factory CollectionMetricItemResponse.fromJson(Map<String, dynamic> json) =>
      _$CollectionMetricItemResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CollectionMetricItemResponseToJson(this);
}

@JsonSerializable()
class CollectionSummary {
  @JsonKey(name: "collectionSummaryData", defaultValue: [])
  late List<Map<String, dynamic>>? items;

  @JsonKey(name: "totalContactCount", defaultValue: 0)
  late int? totalContactCount;

  CollectionSummary({this.items, this.totalContactCount});

  factory CollectionSummary.fromJson(Map<String, dynamic> json) =>
      _$CollectionSummaryFromJson(json);

  Map<String, dynamic> toJson() => _$CollectionSummaryToJson(this);
}

@JsonSerializable()
class ActivityDetails {
  @JsonKey(name: "activityDetailsData", defaultValue: [])
  late List<Map<String, dynamic>>? items;

  @JsonKey(name: "totalContactCount", defaultValue: 0)
  late int? totalContactCount;

  ActivityDetails({this.items, this.totalContactCount});

  factory ActivityDetails.fromJson(Map<String, dynamic> json) =>
      _$ActivityDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$ActivityDetailsToJson(this);
}
