import "package:equatable/equatable.dart";

class UpdateReceiptsStatusEntity extends Equatable {
  UpdateReceiptsStatusEntity copyWith({
    String? status,
    String? message,
  }) {
    return UpdateReceiptsStatusEntity(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  final String status;
  final String? message;
  UpdateReceiptsStatusEntity({required this.status, this.message});

  @override
  List<Object?> get props => [status, message];
}
