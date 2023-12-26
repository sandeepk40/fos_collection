// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'online_call_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnlineCallResponseModel _$OnlineCallResponseModelFromJson(
        Map<String, dynamic> json) =>
    OnlineCallResponseModel(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String?,
      messages: (json['messages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$OnlineCallResponseModelToJson(
        OnlineCallResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorCode': instance.errorCode,
      'messages': instance.messages,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      success: json['success'] == null
          ? null
          : SuccessResponse.fromJson(json['success'] as Map<String, dynamic>),
      fault: json['fault'] == null
          ? null
          : Fault.fromJson(json['fault'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'success': instance.success,
      'fault': instance.fault,
    };

Fault _$FaultFromJson(Map<String, dynamic> json) => Fault(
      faultstring: json['faultstring'] as String?,
      detail: json['detail'] == null
          ? null
          : Detail.fromJson(json['detail'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FaultToJson(Fault instance) => <String, dynamic>{
      'faultstring': instance.faultstring,
      'detail': instance.detail,
    };

Detail _$DetailFromJson(Map<String, dynamic> json) => Detail(
      errorcode: json['errorcode'] as String?,
    );

Map<String, dynamic> _$DetailToJson(Detail instance) => <String, dynamic>{
      'errorcode': instance.errorcode,
    };

SuccessResponse _$SuccessResponseFromJson(Map<String, dynamic> json) =>
    SuccessResponse(
      status: json['status'] as String?,
      message: json['message'] as String?,
      callId: json['call_id'] as String?,
    );

Map<String, dynamic> _$SuccessResponseToJson(SuccessResponse instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'call_id': instance.callId,
    };
