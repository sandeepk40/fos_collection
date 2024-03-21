// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'emandate_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EMandateResponseModel _$EMandateResponseModelFromJson(
        Map<String, dynamic> json) =>
    EMandateResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] as String?,
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EMandateResponseModelToJson(
        EMandateResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
