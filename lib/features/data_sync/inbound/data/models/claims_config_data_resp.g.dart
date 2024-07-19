// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'claims_config_data_resp.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClaimsConfigDataResp _$ClaimsConfigDataRespFromJson(
        Map<String, dynamic> json) =>
    ClaimsConfigDataResp(
      status: json['status'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ClaimsConfigData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ClaimsConfigDataRespToJson(
        ClaimsConfigDataResp instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };

ClaimsConfigData _$ClaimsConfigDataFromJson(Map<String, dynamic> json) =>
    ClaimsConfigData(
      configName: json['configName'] as String?,
      configValues: (json['configValues'] as List<dynamic>?)
          ?.map(
              (e) => ClaimsConfigDataValue.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ClaimsConfigDataToJson(ClaimsConfigData instance) =>
    <String, dynamic>{
      'configName': instance.configName,
      'configValues': instance.configValues?.map((e) => e.toJson()).toList(),
    };

ClaimsConfigDataValue _$ClaimsConfigDataValueFromJson(
        Map<String, dynamic> json) =>
    ClaimsConfigDataValue(
      value: json['value'] as String?,
      isChildPresent: json['isChildPresent'] as bool?,
      children: (json['children'] as List<dynamic>?)
          ?.map(
              (e) => ClaimsConfigDataValue.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ClaimsConfigDataValueToJson(
        ClaimsConfigDataValue instance) =>
    <String, dynamic>{
      'value': instance.value,
      'isChildPresent': instance.isChildPresent,
      'children': instance.children?.map((e) => e.toJson()).toList(),
    };
