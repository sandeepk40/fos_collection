import "package:equatable/equatable.dart";

class CreatePayInSlipEntity extends Equatable {
  CreatePayInSlipEntity copyWith({
    String? status,
    String? message,
    List<String>? payInSlipNo,
  }) {
    return CreatePayInSlipEntity(
        status: status ?? this.status,
        message: message ?? this.message,
        payInSlipNo: payInSlipNo ?? this.payInSlipNo);
  }

  final String status;
  final String? message;
  final List<String>? payInSlipNo;
  CreatePayInSlipEntity({required this.status, this.message, this.payInSlipNo});

  @override
  List<Object?> get props => [status, message, payInSlipNo];
}
