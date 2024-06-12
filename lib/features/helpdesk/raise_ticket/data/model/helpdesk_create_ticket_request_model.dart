import "package:json_annotation/json_annotation.dart";
part "helpdesk_create_ticket_request_model.g.dart";

@JsonSerializable()
class HelpdeskCreateTicketRequestModel {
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

  @JsonKey(name: "s3Attachments")
  late List<UploadAttachments>? uploadTicketAttachmentsList;

  HelpdeskCreateTicketRequestModel(
      {required this.email,
      required this.briefDescription,
      required this.applicationName,
      required this.subCategory1,
      required this.subCategory2,
      this.uploadTicketAttachmentsList});

  factory HelpdeskCreateTicketRequestModel.fromJson(
          Map<String, dynamic> json) =>
      _$HelpdeskCreateTicketRequestModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$HelpdeskCreateTicketRequestModelToJson(this);
}

@JsonSerializable()
class UploadAttachments {
  @JsonKey(name: "content", defaultValue: "")
  late String? content;

  @JsonKey(name: "extension", defaultValue: "")
  late String? extension;

  @JsonKey(name: "name", defaultValue: "")
  late String? name;

  UploadAttachments({
    this.name,
    this.extension,
    this.content,
  });

  factory UploadAttachments.fromJson(Map<String, dynamic> json) =>
      _$UploadAttachmentsFromJson(json);

  Map<String, dynamic> toJson() => _$UploadAttachmentsToJson(this);
}
