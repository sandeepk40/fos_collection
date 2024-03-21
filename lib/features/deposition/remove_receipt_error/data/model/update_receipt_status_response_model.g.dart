// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_receipt_status_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateReceiptStatusResponseModel _$UpdateReceiptStatusResponseModelFromJson(
        Map<String, dynamic> json) =>
    UpdateReceiptStatusResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] as String,
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UpdateReceiptStatusResponseModelToJson(
        UpdateReceiptStatusResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
