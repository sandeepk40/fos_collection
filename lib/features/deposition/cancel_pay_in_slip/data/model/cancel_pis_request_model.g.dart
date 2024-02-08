// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_pis_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CancelPayInSlipRequestModel _$CancelPayInSlipRequestModelFromJson(
        Map<String, dynamic> json) =>
    CancelPayInSlipRequestModel(
      pisNumbers: (json['pisNumbers'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$CancelPayInSlipRequestModelToJson(
        CancelPayInSlipRequestModel instance) =>
    <String, dynamic>{
      'pisNumbers': instance.pisNumbers,
    };
