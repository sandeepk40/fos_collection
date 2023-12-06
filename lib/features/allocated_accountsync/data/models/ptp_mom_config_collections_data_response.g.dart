// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ptp_mom_config_collections_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PTPMOMConfigCollectionsDataResp _$PTPMOMConfigCollectionsDataRespFromJson(
        Map<String, dynamic> json) =>
    PTPMOMConfigCollectionsDataResp(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : ConfigurationsDataResp.fromJson(
              json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$PTPMOMConfigCollectionsDataRespToJson(
        PTPMOMConfigCollectionsDataResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

ConfigurationsDataResp _$ConfigurationsDataRespFromJson(
        Map<String, dynamic> json) =>
    ConfigurationsDataResp(
      configList: (json['configs'] as List<dynamic>?)
          ?.map((e) =>
              ConfigurationsResponseList.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ConfigurationsDataRespToJson(
        ConfigurationsDataResp instance) =>
    <String, dynamic>{
      'configs': instance.configList,
    };

ConfigurationsResponseList _$ConfigurationsResponseListFromJson(
        Map<String, dynamic> json) =>
    ConfigurationsResponseList(
      configName: json['configName'] as String?,
      configValues: (json['configValues'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ConfigurationsResponseListToJson(
        ConfigurationsResponseList instance) =>
    <String, dynamic>{
      'configName': instance.configName,
      'configValues': instance.configValues,
    };
