// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'online_call_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnlineCallRequestModel _$OnlineCallRequestModelFromJson(
        Map<String, dynamic> json) =>
    OnlineCallRequestModel(
      agentNumber: json['agent_number'] as String,
      customerNumber: json['customer_number'] as String,
    );

Map<String, dynamic> _$OnlineCallRequestModelToJson(
        OnlineCallRequestModel instance) =>
    <String, dynamic>{
      'agent_number': instance.agentNumber,
      'customer_number': instance.customerNumber,
    };
