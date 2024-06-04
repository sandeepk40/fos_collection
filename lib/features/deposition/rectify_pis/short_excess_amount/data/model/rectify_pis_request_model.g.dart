// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rectify_pis_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RectifyPisRequestModel _$RectifyPisRequestModelFromJson(
        Map<String, dynamic> json) =>
    RectifyPisRequestModel(
      pisNo: json['pisNo'] as String,
      accountType: json['accountType'] as String,
      paymentMode: json['paymentMode'] as String,
      reason: json['reason'] as String,
      reasonType: json['reasonType'] as String,
    );

Map<String, dynamic> _$RectifyPisRequestModelToJson(
        RectifyPisRequestModel instance) =>
    <String, dynamic>{
      'pisNo': instance.pisNo,
      'accountType': instance.accountType,
      'paymentMode': instance.paymentMode,
      'reason': instance.reason,
      'reasonType': instance.reasonType,
    };
