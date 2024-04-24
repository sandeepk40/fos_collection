// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_teams_details_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyTeamsDetailsResponseModel _$MyTeamsDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    MyTeamsDetailsResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : MyTeamsActivityData.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MyTeamsDetailsResponseModelToJson(
        MyTeamsDetailsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

MyTeamsActivityData _$MyTeamsActivityDataFromJson(Map<String, dynamic> json) =>
    MyTeamsActivityData(
      dataStatus: json['dataStatus'] as String,
      lastSynced:
          const DateTimeConverter().fromJson(json['last_synced'] as String?),
      ftd: json['FTD'] == null
          ? null
          : CollectionMetricItemResponse.fromJson(
              json['FTD'] as Map<String, dynamic>),
      mtd: json['MTD'] == null
          ? null
          : CollectionMetricItemResponse.fromJson(
              json['MTD'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MyTeamsActivityDataToJson(
        MyTeamsActivityData instance) =>
    <String, dynamic>{
      'dataStatus': instance.dataStatus,
      'last_synced': const DateTimeConverter().toJson(instance.lastSynced),
      'FTD': instance.ftd,
      'MTD': instance.mtd,
    };

CollectionMetricItemResponse _$CollectionMetricItemResponseFromJson(
        Map<String, dynamic> json) =>
    CollectionMetricItemResponse(
      collectionSummary: CollectionSummary.fromJson(
          json['collectionSummary'] as Map<String, dynamic>),
      activityDetails: ActivityDetails.fromJson(
          json['activityDetails'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CollectionMetricItemResponseToJson(
        CollectionMetricItemResponse instance) =>
    <String, dynamic>{
      'collectionSummary': instance.collectionSummary,
      'activityDetails': instance.activityDetails,
    };

CollectionSummary _$CollectionSummaryFromJson(Map<String, dynamic> json) =>
    CollectionSummary(
      items: (json['collectionSummaryData'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          [],
      totalContactCount: json['totalContactCount'] as int? ?? 0,
    );

Map<String, dynamic> _$CollectionSummaryToJson(CollectionSummary instance) =>
    <String, dynamic>{
      'collectionSummaryData': instance.items,
      'totalContactCount': instance.totalContactCount,
    };

ActivityDetails _$ActivityDetailsFromJson(Map<String, dynamic> json) =>
    ActivityDetails(
      items: (json['activityDetailsData'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          [],
      totalContactCount: json['totalContactCount'] as int? ?? 0,
    );

Map<String, dynamic> _$ActivityDetailsToJson(ActivityDetails instance) =>
    <String, dynamic>{
      'activityDetailsData': instance.items,
      'totalContactCount': instance.totalContactCount,
    };
