import "package:equatable/equatable.dart";

class OnlineCallRequestModel with EquatableMixin {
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

  @override
  List<Object?> get props => [k_number,agent_number,customer_number,caller_id];
}
