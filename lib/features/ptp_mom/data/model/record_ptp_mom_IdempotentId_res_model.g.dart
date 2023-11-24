// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_ptp_mom_IdempotentId_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordPtpMomIdempotentIdResponseModel
    _$RecordPtpMomIdempotentIdResponseModelFromJson(
            Map<String, dynamic> json) =>
        RecordPtpMomIdempotentIdResponseModel(
          status: json['status'] as String,
          data: RecordPtpMomIdempotentIdResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
          errorCode: json['errorCode'] as String? ?? "",
          errorResponse: json['errorMessages'] == null
              ? null
              : ErrorResponse.fromJson(
                  json['errorMessages'] as Map<String, dynamic>),
        );

Map<String, dynamic> _$RecordPtpMomIdempotentIdResponseModelToJson(
        RecordPtpMomIdempotentIdResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

RecordPtpMomIdempotentIdResponseData
    _$RecordPtpMomIdempotentIdResponseDataFromJson(Map<String, dynamic> json) =>
        RecordPtpMomIdempotentIdResponseData(
          idempotenetId: json['idempotenetId'] as String?,
          status: json['status'] as String?,
        );

Map<String, dynamic> _$RecordPtpMomIdempotentIdResponseDataToJson(
        RecordPtpMomIdempotentIdResponseData instance) =>
    <String, dynamic>{
      'idempotenetId': instance.idempotenetId,
      'status': instance.status,
    };
