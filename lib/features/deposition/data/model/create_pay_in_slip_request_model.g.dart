// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_pay_in_slip_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreatePayInSlipRequestModel _$CreatePayInSlipRequestModelFromJson(
        Map<String, dynamic> json) =>
    CreatePayInSlipRequestModel(
      paymentMode: json['paymentMode'] as String,
      paymentCollectionsIds: (json['paymentCollectionsIds'] as List<dynamic>)
          .map((e) => e as int)
          .toList(),
    );

Map<String, dynamic> _$CreatePayInSlipRequestModelToJson(
        CreatePayInSlipRequestModel instance) =>
    <String, dynamic>{
      'paymentMode': instance.paymentMode,
      'paymentCollectionsIds': instance.paymentCollectionsIds,
    };
