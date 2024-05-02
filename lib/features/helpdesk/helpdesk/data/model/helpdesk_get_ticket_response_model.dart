import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "helpdesk_get_ticket_response_model.g.dart";

@JsonSerializable()
class HelpdeskGetTicketResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late Data? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  HelpdeskGetTicketResponseModel({
    this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory HelpdeskGetTicketResponseModel.fromJson(Map<String, dynamic> json) =>
      _$HelpdeskGetTicketResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$HelpdeskGetTicketResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "helpDeskTickets")
  late List<HelpdeskTicketData>? listOfTickets;

  Data({this.listOfTickets});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class HelpdeskTicketData {
  @JsonKey(name: "id")
  late int? ticketId;

  @JsonKey(name: "issueType", defaultValue: "")
  late String? issueType;

  @JsonKey(name: "issueSubType", defaultValue: "")
  late String? issueSubType;

  @JsonKey(name: "createdOn", defaultValue: "")
  late String? createdOn;

  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  HelpdeskTicketData({
    this.ticketId,
    this.issueType,
    this.issueSubType,
    this.createdOn,
    this.status,
  });

  factory HelpdeskTicketData.fromJson(Map<String, dynamic> json) =>
      _$HelpdeskTicketDataFromJson(json);

  Map<String, dynamic> toJson() => _$HelpdeskTicketDataToJson(this);
}
