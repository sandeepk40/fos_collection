import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "helpdesk_create_ticket_response_model.g.dart";

@JsonSerializable()
class HelpdeskCreateTicketResponseModel {

  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late TicketId? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  HelpdeskCreateTicketResponseModel({
    required this.status,
    required this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory HelpdeskCreateTicketResponseModel.fromJson(
      Map<String, dynamic> json) =>
      _$HelpdeskCreateTicketResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$HelpdeskCreateTicketResponseModelToJson(this);
}

@JsonSerializable()
class TicketId {
  @JsonKey(name: "TicketId")
  int? ticketId;

  TicketId({
    required this.ticketId,
  });


  factory TicketId.fromJson(Map<String, dynamic> json) =>
      _$TicketIdFromJson(json);

  Map<String, dynamic> toJson() => _$TicketIdToJson(this);
}
