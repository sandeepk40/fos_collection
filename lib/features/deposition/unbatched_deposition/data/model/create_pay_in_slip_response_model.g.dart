// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_pay_in_slip_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatePayInSlipResponseModel _$CreatePayInSlipResponseModelFromJson(
        Map<String, dynamic> json) =>
    CreatePayInSlipResponseModel(
      status: json['status'] as String? ?? '',
      data: Data.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorMessages'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorMessages'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreatePayInSlipResponseModelToJson(
        CreatePayInSlipResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorMessages': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      message: json['message'] as String? ?? '',
      payInSlipNo: (json['payInSlipNo'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'message': instance.message,
      'payInSlipNo': instance.payInSlipNo,
    };
