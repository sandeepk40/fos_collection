import "package:json_annotation/json_annotation.dart";
part "helpdesk_create_ticket_request_model.g.dart";

@JsonSerializable()
class HelpdeskCreateTicketRequestModel{
  @JsonKey(name: "email")
  final String email;

  @JsonKey(name: "brief_description")
  final String? briefDescription;

  @JsonKey(name: "application_name")
  final String applicationName;

  @JsonKey(name: "sub_category_1")
  final String subCategory1;

  @JsonKey(name: "sub_category_2")
  final String subCategory2;

  @JsonKey(name: "attachments")
  final List<dynamic>? attachments;

  HelpdeskCreateTicketRequestModel({
    required this.email,
    required this.briefDescription,
    required this.applicationName,
    required this.subCategory1,
    required this.subCategory2,
    this.attachments
  });

  factory HelpdeskCreateTicketRequestModel.fromJson(Map<String, dynamic> json) =>
      _$HelpdeskCreateTicketRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$HelpdeskCreateTicketRequestModelToJson(this);
}

