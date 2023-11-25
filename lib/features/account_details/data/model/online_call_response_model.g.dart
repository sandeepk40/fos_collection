// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'online_call_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OnlineCallResponseModel _$OnlineCallResponseModelFromJson(
        Map<String, dynamic> json) =>
    OnlineCallResponseModel(
      status: json['status'] as String,
      data: Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OnlineCallResponseModelToJson(
        OnlineCallResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      success: json['success'] == null
          ? null
          : Success.fromJson(json['success'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'success': instance.success,
    };

Success _$SuccessFromJson(Map<String, dynamic> json) => Success(
      status: json['status'] as String?,
      message: json['message'] as String?,
      callId: json['call_id'] as String?,
    );

Map<String, dynamic> _$SuccessToJson(Success instance) => <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'call_id': instance.callId,
    };
