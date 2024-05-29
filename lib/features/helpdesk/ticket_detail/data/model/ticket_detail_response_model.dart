import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";
part "ticket_detail_response_model.g.dart";

@JsonSerializable()
class TicketDetailResponseModel {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late Data? data;

  @JsonKey(name: "errorCode", defaultValue: "")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  TicketDetailResponseModel({
    this.status,
    this.data,
    this.errorCode = "",
    this.errorResponse,
  });

  factory TicketDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$TicketDetailResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketDetailResponseModelToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: "ticket")
  TicketDetail? ticketDetail;

  Data({this.ticketDetail});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class TicketDetail {
  @JsonKey(name: "id", defaultValue: "")
  late String? ticketId;

  @JsonKey(name: "issueType", defaultValue: "")
  late String? issueType;

  @JsonKey(name: "issueSubType", defaultValue: "")
  late String? issueSubType;

  @JsonKey(name: "createdOn", defaultValue: "")
  late String? createdOn;

  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "initialComment", defaultValue: "")
  late String? initialComment;

  @JsonKey(name: "finalComment", defaultValue: "")
  late String? finalComment;

  @JsonKey(name: "attachments")
  late List<Attachments>? attachments;

  TicketDetail(
      {this.ticketId,
      this.issueType,
      this.issueSubType,
      this.createdOn,
      this.status,
      this.attachments,
      this.finalComment,
      this.initialComment});

  factory TicketDetail.fromJson(Map<String, dynamic> json) =>
      _$TicketDetailFromJson(json);

  Map<String, dynamic> toJson() => _$TicketDetailToJson(this);
}

@JsonSerializable()
class Attachments {
  @JsonKey(name: "attachmentURL", defaultValue: "")
  late String? attachmentUrl;

  @JsonKey(name: "contentType", defaultValue: "")
  late String? contentType;

  @JsonKey(name: "createdAt", defaultValue: "")
  late String? createdAt;

  @JsonKey(name: "id", defaultValue: 0)
  late int? id;

  @JsonKey(name: "name", defaultValue: "")
  late String? name;

  @JsonKey(name: "size", defaultValue: 0)
  late int? size;

  @JsonKey(name: "updatedAt", defaultValue: "")
  late String? updatedAt;

  Attachments(
      {this.attachmentUrl,
      this.contentType,
      this.createdAt,
      this.id,
      this.name,
      this.size,
      this.updatedAt});

  factory Attachments.fromJson(Map<String, dynamic> json) =>
      _$AttachmentsFromJson(json);

  Map<String, dynamic> toJson() => _$AttachmentsToJson(this);
}
