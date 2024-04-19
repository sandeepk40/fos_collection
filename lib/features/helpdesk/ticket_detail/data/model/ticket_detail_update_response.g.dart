// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_detail_update_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketDetailUpdateResponseModel _$TicketDetailUpdateResponseModelFromJson(
        Map<String, dynamic> json) =>
    TicketDetailUpdateResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] as String?,
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TicketDetailUpdateResponseModelToJson(
        TicketDetailUpdateResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };
