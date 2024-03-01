// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConfigResponseModel _$ConfigResponseModelFromJson(Map<String, dynamic> json) =>
    ConfigResponseModel(
      status: json['status'] as String?,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => ConfigResponseData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? "",
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ConfigResponseModelToJson(
        ConfigResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };

ConfigResponseData _$ConfigResponseDataFromJson(Map<String, dynamic> json) =>
    ConfigResponseData(
      configName: json['configName'] as String?,
      configValues: (json['configValues'] as List<dynamic>?)
          ?.map((e) =>
              ConfigResponseDataValue.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ConfigResponseDataToJson(ConfigResponseData instance) =>
    <String, dynamic>{
      'configName': instance.configName,
      'configValues': instance.configValues?.map((e) => e.toJson()).toList(),
    };

ConfigResponseDataValue _$ConfigResponseDataValueFromJson(
        Map<String, dynamic> json) =>
    ConfigResponseDataValue(
      value: json['value'] as String?,
      isChildPresent: json['isChildPresent'] as bool?,
      children: (json['children'] as List<dynamic>?)
          ?.map((e) =>
              ConfigResponseDataValue.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ConfigResponseDataValueToJson(
        ConfigResponseDataValue instance) =>
    <String, dynamic>{
      'value': instance.value,
      'isChildPresent': instance.isChildPresent,
      'children': instance.children?.map((e) => e.toJson()).toList(),
    };
