// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_qr_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetQRDataResponseModel _$GetQRDataResponseModelFromJson(
        Map<String, dynamic> json) =>
    GetQRDataResponseModel(
      status: json['status'] as String? ?? '',
      errorCode: json['errorCode'] as String? ?? '',
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetQRDataResponseModelToJson(
        GetQRDataResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'data': instance.data,
      'errorResponse': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      encryptionValue: json['EncryptionValue'] as String? ?? '',
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'EncryptionValue': instance.encryptionValue,
    };
