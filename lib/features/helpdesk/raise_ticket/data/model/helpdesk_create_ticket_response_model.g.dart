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
          : HelpdeskCreateTicketData.fromJson(
              json['data'] as Map<String, dynamic>),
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

HelpdeskCreateTicketData _$HelpdeskCreateTicketDataFromJson(
        Map<String, dynamic> json) =>
    HelpdeskCreateTicketData(
      serviceRequest: json['service_request'] == null
          ? null
          : ServiceRequest.fromJson(
              json['service_request'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HelpdeskCreateTicketDataToJson(
        HelpdeskCreateTicketData instance) =>
    <String, dynamic>{
      'service_request': instance.serviceRequest,
    };

ServiceRequest _$ServiceRequestFromJson(Map<String, dynamic> json) =>
    ServiceRequest(
      id: json['id'] as int?,
    );

Map<String, dynamic> _$ServiceRequestToJson(ServiceRequest instance) =>
    <String, dynamic>{
      'id': instance.id,
    };
