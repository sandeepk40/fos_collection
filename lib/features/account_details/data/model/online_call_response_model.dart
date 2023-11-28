import "package:json_annotation/json_annotation.dart";
part "online_call_response_model.g.dart";

@JsonSerializable()
class OnlineCallResponseModel {

  @JsonKey(name: "status")
  late String? status;

  @JsonKey(name: "errorCode")
  String? errorCode;

  @JsonKey(name: "messages")
  List<String>? messages;

  @JsonKey(name: "data")
  late Data? data;

  OnlineCallResponseModel({
    this.status,
    this.data,
    this.errorCode,
    this.messages
  });

  factory OnlineCallResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OnlineCallResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$OnlineCallResponseModelToJson(this);
}

@JsonSerializable()
class Data {

  @JsonKey(name: "success")
  SuccessResponse? success;
  @JsonKey(name: "fault")
  Fault? fault;

  Data({this.success,this.fault});

  factory Data.fromJson(Map<String, dynamic> json) =>
      _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);

}
@JsonSerializable()
class Fault {
  @JsonKey(name: "faultstring")
  String? faultstring;
  @JsonKey(name: "detail")
  Detail? detail;

  Fault({this.faultstring,this.detail});

  factory Fault.fromJson(Map<String, dynamic> json) =>
      _$FaultFromJson(json);

  Map<String, dynamic> toJson() => _$FaultToJson(this);
}

@JsonSerializable()
class Detail {
  @JsonKey(name: "errorcode")
  String? errorcode;

  Detail({this.errorcode});

  factory Detail.fromJson(Map<String, dynamic> json) =>
      _$DetailFromJson(json);

  Map<String, dynamic> toJson() => _$DetailToJson(this);
}

@JsonSerializable()
class SuccessResponse {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "call_id")
  String? callId;

  SuccessResponse({this.status,this.message,this.callId});

  factory SuccessResponse.fromJson(Map<String, dynamic> json) =>
      _$SuccessResponseFromJson(json);

  Map<String, dynamic> toJson() => _$SuccessResponseToJson(this);

}