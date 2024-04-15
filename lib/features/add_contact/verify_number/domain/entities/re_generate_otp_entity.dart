import "package:equatable/equatable.dart";

class ReGenerateOtpEntity extends Equatable {
  String? message;
  String? status;

  ReGenerateOtpEntity({this.message, this.status});

  @override
  List<Object?> get props => <Object?>[message, status];
}