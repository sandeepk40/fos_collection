import "package:json_annotation/json_annotation.dart";
part "ticket_detail_update_request_model.g.dart";

@JsonSerializable()
class TicketDetailUpdateRequestModel {
  @JsonKey(name: "description")
  late String? description;

  @JsonKey(name: "attachments")
  late List<dynamic>? attachments;

  TicketDetailUpdateRequestModel({this.description, this.attachments});

  factory TicketDetailUpdateRequestModel.fromJson(Map<String, dynamic> json) =>
      _$TicketDetailUpdateRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketDetailUpdateRequestModelToJson(this);
}
