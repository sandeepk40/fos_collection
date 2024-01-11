// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cutsomer_traceable_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CustomerTraceableResponseModel _$CustomerTraceableResponseModelFromJson(
        Map<String, dynamic> json) =>
    CustomerTraceableResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] as String?,
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CustomerTraceableResponseModelToJson(
        CustomerTraceableResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };
