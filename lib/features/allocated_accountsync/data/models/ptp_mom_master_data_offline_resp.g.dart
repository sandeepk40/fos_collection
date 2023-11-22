// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ptp_mom_master_data_offline_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PTPMOMMasterDataOfflineResp _$PTPMOMMasterDataOfflineRespFromJson(
        Map<String, dynamic> json) =>
    PTPMOMMasterDataOfflineResp(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : PTPMOMMasterDataOfflineDataResp.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PTPMOMMasterDataOfflineRespToJson(
        PTPMOMMasterDataOfflineResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

PTPMOMMasterDataOfflineDataResp _$PTPMOMMasterDataOfflineDataRespFromJson(
        Map<String, dynamic> json) =>
    PTPMOMMasterDataOfflineDataResp(
      dispositionData: (json['disposition'] as List<dynamic>?)
          ?.map((e) => DispositionDataOfflineModelResp.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      personContactedData: (json['personContacted'] as List<dynamic>?)
          ?.map((e) => PTPMOMCommonDataOfflineModelResp.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      vehicleWithData: (json['vehicleWith'] as List<dynamic>?)
          ?.map((e) => PTPMOMCommonDataOfflineModelResp.fromJson(
              e as Map<String, dynamic>))
          .toList(),
      proofOfVisitData: (json['proofOfVisit'] as List<dynamic>?)
          ?.map((e) => PTPMOMCommonDataOfflineModelResp.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$PTPMOMMasterDataOfflineDataRespToJson(
        PTPMOMMasterDataOfflineDataResp instance) =>
    <String, dynamic>{
      'disposition': instance.dispositionData,
      'personContacted': instance.personContactedData,
      'vehicleWith': instance.vehicleWithData,
      'proofOfVisit': instance.proofOfVisitData,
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
    );

Map<String, dynamic> _$SubDispositionDataOfflineModelRespToJson(
        SubDispositionDataOfflineModelResp instance) =>
    <String, dynamic>{
      'name': instance.name,
      'actionCode': instance.actionCode,
      'contactMode': instance.contactMode,
    };

PTPMOMCommonDataOfflineModelResp _$PTPMOMCommonDataOfflineModelRespFromJson(
        Map<String, dynamic> json) =>
    PTPMOMCommonDataOfflineModelResp(
      name: json['name'] as String?,
    );

Map<String, dynamic> _$PTPMOMCommonDataOfflineModelRespToJson(
        PTPMOMCommonDataOfflineModelResp instance) =>
    <String, dynamic>{
      'name': instance.name,
    };
