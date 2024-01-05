import "package:json_annotation/json_annotation.dart";
import "package:network/endpoints/common/error_response.dart";

part "send_error_api_details_resp.g.dart";

@JsonSerializable()
class SendErrorApiDetailsResp {
  @JsonKey(name: "status", defaultValue: "")
  late String? status;

  @JsonKey(name: "data")
  late String? data;

  @JsonKey(name: "errorCode")
  late String? errorCode;

  @JsonKey(name: "errorResponse")
  ErrorResponse? errorResponse;

  SendErrorApiDetailsResp({
    required this.status,
    required this.data,
    this.errorCode,
    this.errorResponse,
  });

  factory SendErrorApiDetailsResp.fromJson(Map<String, dynamic> json) =>
      _$SendErrorApiDetailsRespFromJson(json);

  Map<String, dynamic> toJson() => _$SendErrorApiDetailsRespToJson(this);
}
