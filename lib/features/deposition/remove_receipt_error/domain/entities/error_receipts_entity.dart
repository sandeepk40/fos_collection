import "package:equatable/equatable.dart";

import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

class ErrorReceiptsEntity extends Equatable {
  final List<ReceiptDataEntity>? cashErrReceipts;
  final List<ReceiptDataEntity>? ddErrReceipts;
  final List<ReceiptDataEntity>? chequeErrReceipts;

  ErrorReceiptsEntity copyWith({
    List<ReceiptDataEntity>? cashErrReceipts,
    List<ReceiptDataEntity>? ddErrReceipts,
    List<ReceiptDataEntity>? chequeErrReceipts,
  }) {
    return ErrorReceiptsEntity(
      cashErrReceipts: cashErrReceipts ?? this.cashErrReceipts,
      ddErrReceipts: ddErrReceipts ?? this.ddErrReceipts,
      chequeErrReceipts: chequeErrReceipts ?? this.chequeErrReceipts,
    );
  }

  ErrorReceiptsEntity(
      {this.cashErrReceipts, this.ddErrReceipts, this.chequeErrReceipts});

  @override
  List<Object?> get props =>
      [cashErrReceipts, ddErrReceipts, chequeErrReceipts];
}
