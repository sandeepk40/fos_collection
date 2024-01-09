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
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OnlineCallResponseModelToJson(
        OnlineCallResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      message: json['message'] as String?,
      status: json['status'] as String?,
      call_id: json['call_id'] as String?,
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'call_id': instance.call_id,
    };
