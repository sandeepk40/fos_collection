import "package:equatable/equatable.dart";

class VerifyOtpEntity extends Equatable {
  String? message;
  bool? status;

  VerifyOtpEntity({this.message, this.status});

  @override
  List<Object?> get props => <Object?>[message, status];
}
