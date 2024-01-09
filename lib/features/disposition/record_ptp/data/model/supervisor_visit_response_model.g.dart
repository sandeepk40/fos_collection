// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supervisor_visit_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SuperVisorVisitResponseModel _$SuperVisorVisitResponseModelFromJson(
        Map<String, dynamic> json) =>
    SuperVisorVisitResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] as String?,
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SuperVisorVisitResponseModelToJson(
        SuperVisorVisitResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };
