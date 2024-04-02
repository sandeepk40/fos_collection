import "package:equatable/equatable.dart";
import "package:json_annotation/json_annotation.dart";

part "online_call_request_model.g.dart";

@JsonSerializable()
class OnlineCallRequestModel with EquatableMixin {
  @JsonKey(name: "agent_number")
  String agentNumber;

  @JsonKey(name: "customer_number")
  String customerNumber;

  OnlineCallRequestModel({
    required this.agentNumber,
    required this.customerNumber,
  });

  factory OnlineCallRequestModel.fromJson(Map<String, dynamic> json) =>
      _$OnlineCallRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$OnlineCallRequestModelToJson(this);

  @override
  List<Object?> get props => [agentNumber, customerNumber];
}
