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
      (json['dispositionHistory'] as List<dynamic>?)
              ?.map(
                  (e) => PtpMomHistoryModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$PtpMomHistoryDataRespToJson(
        PtpMomHistoryDataResp instance) =>
    <String, dynamic>{
      'dispositionHistory': instance.dispositionHistory,
    };

PtpMomHistoryModel _$PtpMomHistoryModelFromJson(Map<String, dynamic> json) =>
    PtpMomHistoryModel(
      referenceNumber: json['referenceNumber'] as String? ?? '',
      modeOfContact: json['modeOfContact'] as String? ?? '',
      disposition: json['disposition'] as String? ?? '',
      subDisposition: json['subDisposition'] as String? ?? '',
      creationDate: json['creationDate'] as String? ?? '',
      actionCode: json['actionCode'] as String? ?? '',
    );

Map<String, dynamic> _$PtpMomHistoryModelToJson(PtpMomHistoryModel instance) =>
    <String, dynamic>{
      'referenceNumber': instance.referenceNumber,
      'modeOfContact': instance.modeOfContact,
      'creationDate': instance.creationDate,
      'disposition': instance.disposition,
      'subDisposition': instance.subDisposition,
      'actionCode': instance.actionCode,
    };
