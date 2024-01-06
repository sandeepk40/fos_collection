// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'call_status_resp_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CallStatusResponseModel _$CallStatusResponseModelFromJson(
        Map<String, dynamic> json) =>
    CallStatusResponseModel(
      status: json['status'] as String?,
      data: json['data'] == null
          ? null
          : CallStatusDetailsResponseModel.fromJson(
              json['data'] as Map<String, dynamic>),
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CallStatusResponseModelToJson(
        CallStatusResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'errorResponse': instance.errorResponse,
      'data': instance.data,
    };

CallStatusDetailsResponseModel _$CallStatusDetailsResponseModelFromJson(
        Map<String, dynamic> json) =>
    CallStatusDetailsResponseModel(
      message: json['message'] as String?,
      status: json['status'] as String?,
      call_id: json['call_id'] as String?,
    );

Map<String, dynamic> _$CallStatusDetailsResponseModelToJson(
        CallStatusDetailsResponseModel instance) =>
    <String, dynamic>{
      'message': instance.message,
      'status': instance.status,
      'call_id': instance.call_id,
    };
