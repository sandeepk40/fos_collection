import "package:equatable/equatable.dart";

class RegenerateOtpEntity extends Equatable {
  String? message;
  String? status;

  RegenerateOtpEntity({this.message, this.status});

  @override
  List<Object?> get props => <Object?>[message, status];
}
