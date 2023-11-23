import 'dart:convert';

import "package:json_annotation/json_annotation.dart";

OnlineCallResponse onlineCallResponseFromJson(String str) => OnlineCallResponse.fromJson(json.decode(str));

String onlineCallResponseToJson(OnlineCallResponse data) => json.encode(data.toJson());

@JsonSerializable()
class OnlineCallResponse {
  @JsonKey(name: "status", defaultValue: "")
  Data data;

  OnlineCallResponse({
    required this.data,
  });

  factory OnlineCallResponse.fromJson(Map<String, dynamic> json) => OnlineCallResponse(
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data.toJson(),
  };
}

class Data {
  @JsonKey(name: "success", defaultValue: "")
  Success success;

  Data({
    required this.success,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    success: Success.fromJson(json["success"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success.toJson(),
  };
}

class Success {
  @JsonKey(name: "status", defaultValue: "")
  String status;
  @JsonKey(name: "message", defaultValue: "")
  String message;
  @JsonKey(name: "callId", defaultValue: "")
  String callId;

  Success({
    required this.status,
    required this.message,
    required this.callId,
  });

  factory Success.fromJson(Map<String, dynamic> json) => Success(
    status: json["status"],
    message: json["message"],
    callId: json["call_id"],
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "call_id": callId,
  };
}
