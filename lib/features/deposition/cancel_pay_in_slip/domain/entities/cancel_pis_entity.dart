import "package:equatable/equatable.dart";

class CancelPISEntity extends Equatable {
  CancelPISEntity copyWith({
    String? status,
    String? message,
  }) {
    return CancelPISEntity(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  final String status;
  final String? message;
  CancelPISEntity({required this.status, this.message});

  @override
  List<Object?> get props => [status, message];
}
