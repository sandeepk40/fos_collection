import "package:equatable/equatable.dart";

class CreatePayInSlipEntity extends Equatable {
  CreatePayInSlipEntity copyWith({
    String? status,
    String? message,
  }) {
    return CreatePayInSlipEntity(
        status: status ?? this.status, message: message ?? this.message);
  }

  final String status;
  final String? message;
  CreatePayInSlipEntity({required this.status, this.message});

  @override
  List<Object?> get props => [status, message];
}
