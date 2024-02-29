// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consumed_limit_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConsumedLimitResponseModel _$ConsumedLimitResponseModelFromJson(
        Map<String, dynamic> json) =>
    ConsumedLimitResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : ConsumedLimitResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ConsumedLimitResponseModelToJson(
        ConsumedLimitResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data?.toJson(),
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };

ConsumedLimitResponseData _$ConsumedLimitResponseDataFromJson(
        Map<String, dynamic> json) =>
    ConsumedLimitResponseData(
      totalConsumedLimit: json['totalConsumedLimit'] as String? ?? '',
    );

Map<String, dynamic> _$ConsumedLimitResponseDataToJson(
        ConsumedLimitResponseData instance) =>
    <String, dynamic>{
      'totalConsumedLimit': instance.totalConsumedLimit,
    };
