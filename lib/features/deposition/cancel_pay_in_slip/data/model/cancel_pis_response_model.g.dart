// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_pis_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CancelPayInSlipResponseModel _$CancelPayInSlipResponseModelFromJson(
        Map<String, dynamic> json) =>
    CancelPayInSlipResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] as String,
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CancelPayInSlipResponseModelToJson(
        CancelPayInSlipResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };
