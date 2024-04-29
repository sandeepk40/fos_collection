// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'helpdesk_get_ticket_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HelpdeskGetTicketResponseModel _$HelpdeskGetTicketResponseModelFromJson(
        Map<String, dynamic> json) =>
    HelpdeskGetTicketResponseModel(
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

Map<String, dynamic> _$HelpdeskGetTicketResponseModelToJson(
        HelpdeskGetTicketResponseModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'data': instance.data,
      'errorCode': instance.errorCode,
      'errorResponse': instance.errorResponse,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
      listOfTickets: (json['helpDeskTickets'] as List<dynamic>?)
          ?.map((e) => HelpdeskTicketData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
      'helpDeskTickets': instance.listOfTickets,
    };

HelpdeskTicketData _$HelpdeskTicketDataFromJson(Map<String, dynamic> json) =>
    HelpdeskTicketData(
      ticketId: json['id'] as int?,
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
