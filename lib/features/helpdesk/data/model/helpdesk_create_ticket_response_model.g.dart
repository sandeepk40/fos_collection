// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'helpdesk_create_ticket_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HelpdeskCreateTicketResponseModel _$HelpdeskCreateTicketResponseModelFromJson(
        Map<String, dynamic> json) =>
    HelpdeskCreateTicketResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : TicketId.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HelpdeskCreateTicketResponseModelToJson(
        HelpdeskCreateTicketResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

TicketId _$TicketIdFromJson(Map<String, dynamic> json) => TicketId(
      ticketId: json['TicketId'] as int?,
    );

Map<String, dynamic> _$TicketIdToJson(TicketId instance) => <String, dynamic>{
      'TicketId': instance.ticketId,
    };
