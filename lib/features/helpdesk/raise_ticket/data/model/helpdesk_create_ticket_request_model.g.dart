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
      uploadTicketAttachmentsList: (json['s3Attachments'] as List<dynamic>?)
          ?.map((e) => UploadAttachments.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$HelpdeskCreateTicketRequestModelToJson(
        HelpdeskCreateTicketRequestModel instance) =>
    <String, dynamic>{
      'email': instance.email,
      'brief_description': instance.briefDescription,
      'application_name': instance.applicationName,
      'sub_category_1': instance.subCategory1,
      'sub_category_2': instance.subCategory2,
      's3Attachments': instance.uploadTicketAttachmentsList,
    };

UploadAttachments _$UploadAttachmentsFromJson(Map<String, dynamic> json) =>
    UploadAttachments(
      name: json['name'] as String? ?? '',
      extension: json['extension'] as String? ?? '',
      content: json['content'] as String? ?? '',
    );

Map<String, dynamic> _$UploadAttachmentsToJson(UploadAttachments instance) =>
    <String, dynamic>{
      'content': instance.content,
      'extension': instance.extension,
      'name': instance.name,
    };
