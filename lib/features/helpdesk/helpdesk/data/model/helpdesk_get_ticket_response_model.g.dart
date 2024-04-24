// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'helpdesk_get_ticket_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HelpdeskGetTicketResponseModel _$HelpdeskGetTicketResponseModelFromJson(
        Map<String, dynamic> json) =>
    HelpdeskGetTicketResponseModel(
      status: json['status'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => HelpdeskTicketData.fromJson(e as Map<String, dynamic>))
          .toList(),
      errorCode: json['errorCode'] as String? ?? '',
      errorResponse: json['errorResponse'] == null
          ? null
          : ErrorResponse.fromJson(
              json['errorResponse'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$HelpdeskGetTicketResponseModelToJson(
        HelpdeskGetTicketResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

HelpdeskTicketData _$HelpdeskTicketDataFromJson(Map<String, dynamic> json) =>
    HelpdeskTicketData(
      ticketId: json['id'] as String? ?? '',
      issueType: json['issueType'] as String? ?? '',
      issueSubType: json['issueSubType'] as String? ?? '',
      createdOn: json['createdOn'] as String? ?? '',
      status: json['status'] as String? ?? '',
    );

Map<String, dynamic> _$HelpdeskTicketDataToJson(HelpdeskTicketData instance) =>
    <String, dynamic>{
      'id': instance.ticketId,
      'issueType': instance.issueType,
      'issueSubType': instance.issueSubType,
      'createdOn': instance.createdOn,
      'status': instance.status,
    };
