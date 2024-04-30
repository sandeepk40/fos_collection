import "package:equatable/equatable.dart";

class AddContactApiEntity extends Equatable {
  String? message;
  String? status;

  AddContactApiEntity({this.message, this.status});

  @override
  List<Object?> get props => <Object?>[message, status];
}