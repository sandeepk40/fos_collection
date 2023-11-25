import "package:json_annotation/json_annotation.dart";
part "online_call_response_model.g.dart";

@JsonSerializable()
class OnlineCallResponseModel {

  @JsonKey(name: "status")
  late String status;

  @JsonKey(name: "data")
  late Data data;

  OnlineCallResponseModel({
    required this.status,
    required this.data
  });

  factory OnlineCallResponseModel.fromJson(Map<String, dynamic> json) =>
      _$OnlineCallResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$OnlineCallResponseModelToJson(this);
}

@JsonSerializable()
class Data {

  @JsonKey(name: "success")
  Success? success;

  Data({this.success});

  factory Data.fromJson(Map<String, dynamic> json) =>
      _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);

}
@JsonSerializable()
class Success {

  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "call_id")
  String? callId;

  Success({this.status,this.message,this.callId});

  factory Success.fromJson(Map<String, dynamic> json) =>
      _$SuccessFromJson(json);

  Map<String, dynamic> toJson() => _$SuccessToJson(this);

}