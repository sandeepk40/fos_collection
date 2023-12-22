import "package:equatable/equatable.dart";
import "package:json_annotation/json_annotation.dart";
part "online_call_request_model.g.dart";


@JsonSerializable()
class OnlineCallRequestModel with EquatableMixin {
  String agent_number;
  String customer_number;
  OnlineCallRequestModel({
    required this.agent_number,
    required this.customer_number,
  });
  factory OnlineCallRequestModel.fromJson(Map<String, dynamic> json) =>
      _$OnlineCallRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$OnlineCallRequestModelToJson(this);

  @override
  List<Object?> get props => [agent_number, customer_number];
}
