// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supervisor_visit_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SuperVisorVisitResponseModel _$SuperVisorVisitResponseModelFromJson(
        Map<String, dynamic> json) =>
    SuperVisorVisitResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : SuperVisorVisitResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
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
      'data': instance.data?.toJson(),
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };

SuperVisorVisitResponseData _$SuperVisorVisitResponseDataFromJson(
        Map<String, dynamic> json) =>
    SuperVisorVisitResponseData(
      status: json['status'] as String? ?? '',
    );

Map<String, dynamic> _$SuperVisorVisitResponseDataToJson(
        SuperVisorVisitResponseData instance) =>
    <String, dynamic>{
      'status': instance.status,
    };
