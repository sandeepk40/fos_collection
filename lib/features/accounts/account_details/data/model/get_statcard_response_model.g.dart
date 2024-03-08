// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_statcard_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetStatCardResponseModel _$GetStatCardResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetStatCardResponseModel(
      status: json['status'] as String? ?? '',
      statCardData: json['data'] as String?,
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetStatCardResponseModelToJson(
        GetStatCardResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.statCardData,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };
