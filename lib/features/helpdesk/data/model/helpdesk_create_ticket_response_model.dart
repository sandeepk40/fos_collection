import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "helpdesk_create_ticket_response_model.g.dart";

@JsonSerializable()
class HelpDeskCreateTicketResponseModel {
  @JsonKey(name: "service_request")
  late ServiceRequest? serviceRequest;

  HelpDeskCreateTicketResponseModel({
    required this.serviceRequest
  });

  factory HelpDeskCreateTicketResponseModel.fromJson(
      Map<String, dynamic> json) =>
      _$HelpDeskCreateTicketResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$HelpDeskCreateTicketResponseModelToJson(this);
}

@JsonSerializable()
class ServiceRequest {
  @JsonKey(name: "id")
  late int? id;

  ServiceRequest({
    required this.id,
  });

  ServiceRequest({this.id});

  factory ServiceRequest.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequest(json);

  Map<String, dynamic> toJson() => _$ServiceRequest(this);
}
