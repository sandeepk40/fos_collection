// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_ptp_IdempotentId_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordPtpIdempotentIdResponseModel _$RecordPtpIdempotentIdResponseModelFromJson(
        Map<String, dynamic> json) =>
    RecordPtpIdempotentIdResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : RecordPtpIdempotentIdResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecordPtpIdempotentIdResponseModelToJson(
        RecordPtpIdempotentIdResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

RecordPtpIdempotentIdResponseData _$RecordPtpIdempotentIdResponseDataFromJson(
        Map<String, dynamic> json) =>
    RecordPtpIdempotentIdResponseData(
      idempotenetId: json['idempotenetId'] as String? ?? '',
      status: json['status'] as String? ?? '',
    );

Map<String, dynamic> _$RecordPtpIdempotentIdResponseDataToJson(
        RecordPtpIdempotentIdResponseData instance) =>
    <String, dynamic>{
      'idempotenetId': instance.idempotenetId,
      'status': instance.status,
    };
