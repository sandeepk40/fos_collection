// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_ptp_mom_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordPtpMomResponseModel _$RecordPtpMomResponseModelFromJson(
        Map<String, dynamic> json) =>
    RecordPtpMomResponseModel(
      status: json['status'] as String,
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecordPtpMomResponseModelToJson(
        RecordPtpMomResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
