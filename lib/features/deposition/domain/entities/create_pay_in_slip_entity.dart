import "package:equatable/equatable.dart";

class CreatePayInSlipEntity extends Equatable {
  final String status;
  final String? message;
  CreatePayInSlipEntity({required this.status, this.message});

  @override
  List<Object?> get props => [status, message];
}
