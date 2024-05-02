import "package:json_annotation/json_annotation.dart";

import "../../../raise_ticket/data/model/helpdesk_create_ticket_request_model.dart";
part "ticket_detail_update_request_model.g.dart";

@JsonSerializable()
class TicketDetailUpdateRequestModel {
  @JsonKey(name: "description")
  late String? description;

  @JsonKey(name: "attachments")
  late List<UploadAttachments>? uploadTicketAttachmentsList;

  TicketDetailUpdateRequestModel(
      {this.description, this.uploadTicketAttachmentsList});

  factory TicketDetailUpdateRequestModel.fromJson(Map<String, dynamic> json) =>
      _$TicketDetailUpdateRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketDetailUpdateRequestModelToJson(this);
}
