import "package:equatable/equatable.dart";

class CallStatusEntity extends Equatable {
  String? message;
  String? status;
  String? callId;

  CallStatusEntity({this.message, this.status, this.callId});

  @override
  List<Object?> get props => <Object?>[message, status, callId];
}
