import "package:equatable/equatable.dart";

class VerifyOtpEntity extends Equatable {
  String? message;
  String? status;

  VerifyOtpEntity({this.message, this.status});

  @override
  List<Object?> get props => <Object?>[message, status];
}