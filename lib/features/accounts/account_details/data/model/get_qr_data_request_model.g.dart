// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_qr_data_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetQRDataRequestModel _$GetQRDataRequestModelFromJson(
        Map<String, dynamic> json) =>
    GetQRDataRequestModel(
      encryptionValue: json['EncryptionValue'] == null
          ? null
          : EncryptionValue.fromJson(
              json['EncryptionValue'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetQRDataRequestModelToJson(
        GetQRDataRequestModel instance) =>
    <String, dynamic>{
      'EncryptionValue': instance.encryptionValue,
    };

EncryptionValue _$EncryptionValueFromJson(Map<String, dynamic> json) =>
    EncryptionValue(
      refType: json['RefType'] as String? ?? '',
      refNo: json['RefNo'] as String? ?? '',
      headerKey: json['HeaderKey'] as String? ?? '',
    );

Map<String, dynamic> _$EncryptionValueToJson(EncryptionValue instance) =>
    <String, dynamic>{
      'RefType': instance.refType,
      'RefNo': instance.refNo,
      'HeaderKey': instance.headerKey,
    };
