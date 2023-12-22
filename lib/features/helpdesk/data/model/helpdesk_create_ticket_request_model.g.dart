// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'helpdesk_create_ticket_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HelpdeskCreateTicketRequestModel _$HelpdeskCreateTicketRequestModelFromJson(
        Map<String, dynamic> json) =>
    HelpdeskCreateTicketRequestModel(
      email: json['email'] as String,
      briefDescription: json['brief_description'] as String?,
      applicationName: json['application_name'] as String,
      subCategory1: json['sub_category_1'] as String,
      subCategory2: json['sub_category_2'] as String,
      attachments: json['attachments'] as List<dynamic>?,
    );

Map<String, dynamic> _$HelpdeskCreateTicketRequestModelToJson(
        HelpdeskCreateTicketRequestModel instance) =>
    <String, dynamic>{
      'email': instance.email,
      'brief_description': instance.briefDescription,
      'application_name': instance.applicationName,
      'sub_category_1': instance.subCategory1,
      'sub_category_2': instance.subCategory2,
      'attachments': instance.attachments,
    };
