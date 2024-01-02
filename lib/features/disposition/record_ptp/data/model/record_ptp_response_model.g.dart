// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_ptp_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordPtpResponseModel _$RecordPtpResponseModelFromJson(
        Map<String, dynamic> json) =>
    RecordPtpResponseModel(
      status: json['status'] as String? ?? '',
      recordPtpMomResponseData: json['data'] == null
          ? null
          : RecordPtpMomResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecordPtpResponseModelToJson(
        RecordPtpResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.recordPtpMomResponseData?.toJson(),
    };

RecordPtpMomResponseData _$RecordPtpMomResponseDataFromJson(
        Map<String, dynamic> json) =>
    RecordPtpMomResponseData(
      message: json['message'] as String? ?? '',
    );

Map<String, dynamic> _$RecordPtpMomResponseDataToJson(
        RecordPtpMomResponseData instance) =>
    <String, dynamic>{
      'message': instance.message,
    };
