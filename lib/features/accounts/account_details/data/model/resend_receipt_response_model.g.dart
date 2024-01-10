// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resend_receipt_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResendReceiptResponseModel _$ResendReceiptResponseModelFromJson(
        Map<String, dynamic> json) =>
    ResendReceiptResponseModel(
      status: json['status'] as String? ?? '',
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ResendReceiptResponseModelToJson(
        ResendReceiptResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };
