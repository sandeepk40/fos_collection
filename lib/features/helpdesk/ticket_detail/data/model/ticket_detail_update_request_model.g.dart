// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_detail_update_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketDetailUpdateRequestModel _$TicketDetailUpdateRequestModelFromJson(
        Map<String, dynamic> json) =>
    TicketDetailUpdateRequestModel(
      description: json['description'] as String?,
      attachments: json['attachments'] as List<dynamic>?,
    );

Map<String, dynamic> _$TicketDetailUpdateRequestModelToJson(
        TicketDetailUpdateRequestModel instance) =>
    <String, dynamic>{
      'description': instance.description,
      'attachments': instance.attachments,
    };
