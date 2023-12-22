// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'helpdesk_create_ticket_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HelpdeskCreateTicketRequestModel _$HelpdeskCreateTicketRequestModelFromJson(
        Map<String, dynamic> json) =>
    HelpdeskCreateTicketRequestModel(
      email: json['email'] as String,
      briefDescription: json['briefDescription'] as String?,
      applicationName: json['applicationName'] as String,
      subCategory1: json['subCategory1'] as String,
      subCategory2: json['subCategory2'] as String,
      attachments: json['attachments'] as List<dynamic>?,
    );

Map<String, dynamic> _$HelpdeskCreateTicketRequestModelToJson(
        HelpdeskCreateTicketRequestModel instance) =>
    <String, dynamic>{
      'email': instance.email,
      'briefDescription': instance.briefDescription,
      'applicationName': instance.applicationName,
      'subCategory1': instance.subCategory1,
      'subCategory2': instance.subCategory2,
      'attachments': instance.attachments,
    };
