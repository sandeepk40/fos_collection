// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_claims_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubmitClaimsResponseModel _$SubmitClaimsResponseModelFromJson(
        Map<String, dynamic> json) =>
    SubmitClaimsResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] as String?,
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SubmitClaimsResponseModelToJson(
        SubmitClaimsResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };
