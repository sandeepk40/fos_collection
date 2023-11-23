// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_ptp_mom_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordPtpMomResponseModel _$RecordPtpMomResponseModelFromJson(
        Map<String, dynamic> json) =>
    RecordPtpMomResponseModel(
      status: json['status'] as String,
      recordPtpMomResponseData: RecordPtpMomResponseData.fromJson(
          json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecordPtpMomResponseModelToJson(
        RecordPtpMomResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.recordPtpMomResponseData,
    };

RecordPtpMomResponseData _$RecordPtpMomResponseDataFromJson(
        Map<String, dynamic> json) =>
    RecordPtpMomResponseData(
      message: json['message'] as String?,
    );

Map<String, dynamic> _$RecordPtpMomResponseDataToJson(
        RecordPtpMomResponseData instance) =>
    <String, dynamic>{
      'message': instance.message,
    };
