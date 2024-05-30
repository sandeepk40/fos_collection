// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_detail_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketDetailResponseModel _$TicketDetailResponseModelFromJson(
        Map<String, dynamic> json) =>
    TicketDetailResponseModel(
      status: json['status'] as String? ?? '',
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TicketDetailResponseModelToJson(
        TicketDetailResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      ticketDetail: json['ticket'] == null
          ? null
          : TicketDetail.fromJson(json['ticket'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'ticket': instance.ticketDetail,
    };

TicketDetail _$TicketDetailFromJson(Map<String, dynamic> json) => TicketDetail(
      ticketId: json['id'] as String? ?? '',
      issueType: json['issueType'] as String? ?? '',
      issueSubType: json['issueSubType'] as String? ?? '',
      createdOn: json['createdOn'] as String? ?? '',
      status: json['status'] as String? ?? '',
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => Attachments.fromJson(e as Map<String, dynamic>))
          .toList(),
      finalComment: json['finalComment'] as String? ?? '',
      initialComment: json['initialComment'] as String? ?? '',
    );

Map<String, dynamic> _$TicketDetailToJson(TicketDetail instance) =>
    <String, dynamic>{
      'id': instance.ticketId,
      'issueType': instance.issueType,
      'issueSubType': instance.issueSubType,
      'createdOn': instance.createdOn,
      'status': instance.status,
      'initialComment': instance.initialComment,
      'finalComment': instance.finalComment,
      'attachments': instance.attachments,
    };

Attachments _$AttachmentsFromJson(Map<String, dynamic> json) => Attachments(
      attachmentUrl: json['attachmentURL'] as String? ?? '',
      contentType: json['contentType'] as String? ?? '',
      createdAt: json['createdAt'] as String? ?? '',
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      size: json['size'] as int? ?? 0,
      updatedAt: json['updatedAt'] as String? ?? '',
    );

Map<String, dynamic> _$AttachmentsToJson(Attachments instance) =>
    <String, dynamic>{
      'attachmentURL': instance.attachmentUrl,
      'contentType': instance.contentType,
      'createdAt': instance.createdAt,
      'id': instance.id,
      'name': instance.name,
      'size': instance.size,
      'updatedAt': instance.updatedAt,
    };
