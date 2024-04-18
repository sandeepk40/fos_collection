// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_address_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddAddressResponseModel _$AddAddressResponseModelFromJson(
        Map<String, dynamic> json) =>
    AddAddressResponseModel(
      status: json['status'] as String? ?? '',
    )
      ..errorCode = json['errorCode'] as String? ?? ''
      ..errorResponse = json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>);

Map<String, dynamic> _$AddAddressResponseModelToJson(
        AddAddressResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };
