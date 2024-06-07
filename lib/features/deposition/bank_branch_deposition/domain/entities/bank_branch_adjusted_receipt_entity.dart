import "package:equatable/equatable.dart";

class BankBranchAdjustedReceiptEntity with EquatableMixin {
  BankBranchAdjustedReceiptEntity({this.receiptNo, this.receiptAmount});

  String? receiptNo;
  double? receiptAmount;

  BankBranchAdjustedReceiptEntity copyWith(
      {String? receiptNo, double? receiptAmount}) {
    return BankBranchAdjustedReceiptEntity(
        receiptNo: receiptNo ?? this.receiptNo,
        receiptAmount: receiptAmount ?? this.receiptAmount);
  }

  @override
  List<Object?> get props => [receiptNo, receiptAmount];
}
