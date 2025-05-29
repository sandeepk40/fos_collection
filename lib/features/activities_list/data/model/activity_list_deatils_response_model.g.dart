// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_list_deatils_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ActivityListDeatilsResponseModel _$ActivityListDeatilsResponseModelFromJson(
        Map<String, dynamic> json) =>
    ActivityListDeatilsResponseModel(
      status: json['status'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ActivityListData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ActivityListDeatilsResponseModelToJson(
        ActivityListDeatilsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

ActivityListData _$ActivityListDataFromJson(Map<String, dynamic> json) =>
    ActivityListData(
      loanAccountNumber: json['loanAccountNumber'] as String,
      activity: json['activity'] as String,
      timestamp: json['timestamp'] as String,
      nextActionDate: json['nextActionDate'] as String? ?? "-",
    );

Map<String, dynamic> _$ActivityListDataToJson(ActivityListData instance) =>
    <String, dynamic>{
      'loanAccountNumber': instance.loanAccountNumber,
      'activity': instance.activity,
      'timestamp': instance.timestamp,
      'nextActionDate': instance.nextActionDate,
    };
