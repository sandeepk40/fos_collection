import "package:json_annotation/json_annotation.dart";
part 'helpdesk_create_ticket_request_model.g.dart';

@JsonSerializable()
class HelpdeskCreateTicketRequestModel {
  final String email;
  final String? briefDescription;
  final String applicationName;
  final String subCategory1;
  final String subCategory2;
  final List<dynamic>? attachments;

  HelpdeskCreateTicketRequestModel({
    required this.email,
    this.briefDescription,
    required this.applicationName,
    required this.subCategory1,
    required this.subCategory2,
    this.attachments
  });

  factory HelpdeskCreateTicketRequestModel.fromJson(Map<String, dynamic> json) =>
      _$HelpdeskCreateTicketRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$HelpdeskCreateTicketRequestModelToJson(this);
}

