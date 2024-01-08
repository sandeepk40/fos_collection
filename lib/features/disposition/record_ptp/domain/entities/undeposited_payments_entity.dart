import "package:equatable/equatable.dart";

class UnDepositedPaymentsEntity extends Equatable {
  final String? hpaNo;
  final String? receiptNo;
  final double? totalAmount;
  final double? receiptAmount;
  final String? paymentMode;
  final String? batchStatus;
  final String? handOverStatus;
  final String? receiptDate;

  UnDepositedPaymentsEntity(
      {this.hpaNo,
      this.receiptNo,
      this.totalAmount,
      this.receiptDate,
      this.handOverStatus,
      this.batchStatus,
      this.paymentMode,
      this.receiptAmount});

  @override
  List<Object?> get props => [
        hpaNo,
        receiptNo,
        totalAmount,
        receiptDate,
        handOverStatus,
        batchStatus,
        paymentMode,
        receiptAmount,
      ];
}
