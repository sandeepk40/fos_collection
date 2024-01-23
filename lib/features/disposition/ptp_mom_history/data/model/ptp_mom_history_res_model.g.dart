// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ptp_mom_history_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PtpMomHistoryRespModel _$PtpMomHistoryRespModelFromJson(
        Map<String, dynamic> json) =>
    PtpMomHistoryRespModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : PtpMomHistoryDataResp.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PtpMomHistoryRespModelToJson(
        PtpMomHistoryRespModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

PtpMomHistoryDataResp _$PtpMomHistoryDataRespFromJson(
        Map<String, dynamic> json) =>
    PtpMomHistoryDataResp(
      (json['payInSlips'] as List<dynamic>?)
              ?.map(
                  (e) => PtpMomHistoryModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$PtpMomHistoryDataRespToJson(
        PtpMomHistoryDataResp instance) =>
    <String, dynamic>{
      'payInSlips': instance.viewPayInSlips,
    };

PtpMomHistoryModel _$PtpMomHistoryModelFromJson(Map<String, dynamic> json) =>
    PtpMomHistoryModel(
      status: json['status'] as String? ?? '',
    );

Map<String, dynamic> _$PtpMomHistoryModelToJson(PtpMomHistoryModel instance) =>
    <String, dynamic>{
      'status': instance.status,
    };
