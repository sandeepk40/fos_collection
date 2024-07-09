// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_last_sync_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccountLastSyncResponseModel _$AccountLastSyncResponseModelFromJson(
        Map<String, dynamic> json) =>
    AccountLastSyncResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : AccountLastResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AccountLastSyncResponseModelToJson(
        AccountLastSyncResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data?.toJson(),
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };

AccountLastResponseData _$AccountLastResponseDataFromJson(
        Map<String, dynamic> json) =>
    AccountLastResponseData(
      lastSyncTime: json['lastSyncTime'] as String? ?? '',
    );

Map<String, dynamic> _$AccountLastResponseDataToJson(
        AccountLastResponseData instance) =>
    <String, dynamic>{
      'lastSyncTime': instance.lastSyncTime,
    };
