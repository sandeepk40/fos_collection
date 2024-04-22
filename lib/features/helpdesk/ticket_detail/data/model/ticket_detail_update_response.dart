import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "ticket_detail_update_response.g.dart";

@JsonSerializable()
class TicketDetailUpdateResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late String? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  TicketDetailUpdateResponseModel({
    this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory TicketDetailUpdateResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TicketDetailUpdateResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$TicketDetailUpdateResponseModelToJson(this);
}
