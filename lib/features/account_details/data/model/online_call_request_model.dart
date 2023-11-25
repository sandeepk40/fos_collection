import "package:equatable/equatable.dart";
import "package:json_annotation/json_annotation.dart";
part 'online_call_request_model.g.dart';


@JsonSerializable()
class OnlineCallRequestModel {
  String k_number;
  String agent_number;
  String customer_number;
  String caller_id;
  OnlineCallRequestModel({
    required this.k_number,
    required this.agent_number,
    required this.customer_number,
    required this.caller_id,
  });
  factory OnlineCallRequestModel.fromJson(Map<String, dynamic> json) =>
      _$OnlineCallRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$OnlineCallRequestModelToJson(this);
}
