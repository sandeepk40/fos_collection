// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'helpdesk_create_ticket_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HelpDeskCreateTicketResponseModel _$HelpDeskCreateTicketResponseModelFromJson(
        Map<String, dynamic> json) =>
    HelpDeskCreateTicketResponseModel(
      serviceRequest: json['service_request'] == null
          ? null
          : ServiceRequest.fromJson(
              json['service_request'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HelpDeskCreateTicketResponseModelToJson(
        HelpDeskCreateTicketResponseModel instance) =>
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
