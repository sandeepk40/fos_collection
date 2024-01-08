// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ptp_mom_master_data_offline_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PTPMOMMasterDataOfflineResp _$PTPMOMMasterDataOfflineRespFromJson(
        Map<String, dynamic> json) =>
    PTPMOMMasterDataOfflineResp(
      status: json['status'] as String?,
      dispositionData: (json['data'] as List<dynamic>?)
          ?.map((e) => DispositionDataOfflineModelResp.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PTPMOMMasterDataOfflineRespToJson(
        PTPMOMMasterDataOfflineResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.dispositionData,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

DispositionDataOfflineModelResp _$DispositionDataOfflineModelRespFromJson(
        Map<String, dynamic> json) =>
    DispositionDataOfflineModelResp(
      name: json['name'] as String?,
      actionCode: json['actionCode'] as String?,
      subDispositionData: (json['subDisposition'] as List<dynamic>?)
          ?.map((e) => SubDispositionDataOfflineModelResp.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DispositionDataOfflineModelRespToJson(
        DispositionDataOfflineModelResp instance) =>
    <String, dynamic>{
      'name': instance.name,
      'actionCode': instance.actionCode,
      'subDisposition': instance.subDispositionData,
    };

SubDispositionDataOfflineModelResp _$SubDispositionDataOfflineModelRespFromJson(
        Map<String, dynamic> json) =>
    SubDispositionDataOfflineModelResp(
      name: json['name'] as String?,
      actionCode: json['actionCode'] as String?,
      contactMode: json['contactMode'] as String?,
      autoFollowupDays: json['autoFollowupDays'] as int?,
      autoFollowupMonthEnd: json['autoFollowupMonthEnd'] as bool?,
      autoFollowupUnpaid: json['autoFollowupUnpaid'] as bool?,
      enableSupervisorFlag: json['enableSupervisorFlag'] as bool?,
    );

Map<String, dynamic> _$SubDispositionDataOfflineModelRespToJson(
        SubDispositionDataOfflineModelResp instance) =>
    <String, dynamic>{
      'name': instance.name,
      'actionCode': instance.actionCode,
      'contactMode': instance.contactMode,
      'autoFollowupDays': instance.autoFollowupDays,
      'autoFollowupUnpaid': instance.autoFollowupUnpaid,
      'autoFollowupMonthEnd': instance.autoFollowupMonthEnd,
      'enableSupervisorFlag': instance.enableSupervisorFlag,
    };
