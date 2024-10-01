import "package:equatable/equatable.dart";

class GenerateOtpEntity extends Equatable {
  String? message;
  String? status;

  GenerateOtpEntity({this.message, this.status});

  @override
  List<Object?> get props => <Object?>[message, status];
}
