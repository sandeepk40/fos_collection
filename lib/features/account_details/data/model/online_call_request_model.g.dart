// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'online_call_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnlineCallRequestModel _$OnlineCallRequestModelFromJson(
        Map<String, dynamic> json) =>
    OnlineCallRequestModel(
      k_number: json['k_number'] as String,
      agent_number: json['agent_number'] as String,
      customer_number: json['customer_number'] as String,
      caller_id: json['caller_id'] as String,
    );

Map<String, dynamic> _$OnlineCallRequestModelToJson(
        OnlineCallRequestModel instance) =>
    <String, dynamic>{
      'k_number': instance.k_number,
      'agent_number': instance.agent_number,
      'customer_number': instance.customer_number,
      'caller_id': instance.caller_id,
    };
