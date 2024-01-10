// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collect_payment_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CollectPaymentResponseModel _$CollectPaymentResponseModelFromJson(
        Map<String, dynamic> json) =>
    CollectPaymentResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : CollectPaymentResponseData.fromJson(
              json['data'] as Map<String, dynamic>),
    )
      ..errorCode = json['errorCode'] as String? ?? ''
      ..errorResponse = json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>);

Map<String, dynamic> _$CollectPaymentResponseModelToJson(
        CollectPaymentResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data?.toJson(),
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse?.toJson(),
    };

CollectPaymentResponseData _$CollectPaymentResponseDataFromJson(
        Map<String, dynamic> json) =>
    CollectPaymentResponseData(
      message: json['message'] as String? ?? '',
    );

Map<String, dynamic> _$CollectPaymentResponseDataToJson(
        CollectPaymentResponseData instance) =>
    <String, dynamic>{
      'message': instance.message,
    };
