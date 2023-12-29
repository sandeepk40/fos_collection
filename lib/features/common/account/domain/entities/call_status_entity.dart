import "package:equatable/equatable.dart";

class CallStatusEntity extends Equatable {
  final String? message;
  final String? status;
  final String? callId;

  const CallStatusEntity(
      {this.message = "", this.status = "", this.callId = ""});

  @override
  List<Object?> get props => <Object?>[message, status, callId];
}
