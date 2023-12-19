// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'online_call_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnlineCallRequestModel _$OnlineCallRequestModelFromJson(
        Map<String, dynamic> json) =>
    OnlineCallRequestModel(
      agent_number: json['agent_number'] as String,
      customer_number: json['customer_number'] as String,
    );

Map<String, dynamic> _$OnlineCallRequestModelToJson(
        OnlineCallRequestModel instance) =>
    <String, dynamic>{
      'agent_number': instance.agent_number,
      'customer_number': instance.customer_number,
    };
