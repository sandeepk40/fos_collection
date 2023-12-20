import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "helpdesk_create_ticket_response_model.g.dart";

@JsonSerializable()
class HelpDeskCreateTicketResponseModel {
  @JsonKey(name: "service_request")
  ServiceRequest? serviceRequest;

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
  int? id;

  ServiceRequest({
    required this.id,
  });


  factory ServiceRequest.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceRequestToJson(this);
}
