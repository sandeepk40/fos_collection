import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "helpdesk_create_ticket_response_model.g.dart";

@JsonSerializable()
class HelpdeskCreateTicketResponseModel {

  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late HelpdeskCreateTicketData? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  HelpdeskCreateTicketResponseModel({
    this.status,
    this.data,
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
class HelpdeskCreateTicketData {
  @JsonKey(name: "service_request")
  ServiceRequest? serviceRequest;

  HelpdeskCreateTicketData({
     this.serviceRequest,
  });


  factory HelpdeskCreateTicketData.fromJson(Map<String, dynamic> json) =>
      _$HelpdeskCreateTicketDataFromJson(json);

  Map<String, dynamic> toJson() => _$HelpdeskCreateTicketDataToJson(this);
}

@JsonSerializable()
class ServiceRequest {
  @JsonKey(name: "id")
  int? id;

  ServiceRequest({
     this.id,
  });


  factory ServiceRequest.fromJson(Map<String, dynamic> json) =>
      _$ServiceRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ServiceRequestToJson(this);
}
