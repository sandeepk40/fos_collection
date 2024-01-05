import "package:json_annotation/json_annotation.dart";

part "send_error_api_details_req.g.dart";

@JsonSerializable()
class SendErrorApiDetailsReq {
  @JsonKey(name: "requestHeader")
  late Map<String, dynamic> requestHeader;

  @JsonKey(name: "request")
  late Map<String, dynamic> requestBody;

  @JsonKey(name: "response")
  late Map<String, dynamic> response;

  @JsonKey(name: "statusCode")
  late String statusCode;

  @JsonKey(name: "page")
  late String page;

  @JsonKey(name: "url")
  late String url;

  @JsonKey(name: "comments")
  late String comments;

  SendErrorApiDetailsReq({
    required this.requestHeader,
    required this.requestBody,
    required this.response,
    required this.statusCode,
    required this.page,
    required this.url,
    required this.comments,
  });

  factory SendErrorApiDetailsReq.fromJson(Map<String, dynamic> json) =>
      _$SendErrorApiDetailsReqFromJson(json);

  Map<String, dynamic> toJson() => _$SendErrorApiDetailsReqToJson(this);
}
