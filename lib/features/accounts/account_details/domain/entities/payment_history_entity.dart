import "dart:collection";
import "package:equatable/equatable.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../presentation/ui/components/table_widget.dart";

class PaymentHistoryEntity extends Equatable {
  List<PaymentHistoryItemEntity>? payments;
  String? lastReceiptIssuedMobileNo;
  String? currentNACHMandateStatus;
  bool? isLoading;
  String? status;
  String? contactNo;
  String? hpaNo;

  PaymentHistoryEntity(
      {this.payments,
      this.lastReceiptIssuedMobileNo,
      this.currentNACHMandateStatus,
      this.isLoading = false,
      this.status,
      this.hpaNo,
      this.contactNo});

  PaymentHistoryEntity copyWith(
      {List<PaymentHistoryItemEntity>? payments,
      String? lastReceiptIssuedMobileNo,
      String? currentNACHMandateStatus,
      bool? isLoading,
      String? status,
      String? hpaNo,
      String? contactNo}) {
    return PaymentHistoryEntity(
        currentNACHMandateStatus:
            currentNACHMandateStatus ?? this.currentNACHMandateStatus,
        lastReceiptIssuedMobileNo:
            lastReceiptIssuedMobileNo ?? this.lastReceiptIssuedMobileNo,
        payments: payments ?? this.payments,
        isLoading: isLoading ?? this.isLoading,
        status: status ?? this.status,
        hpaNo: hpaNo ?? this.hpaNo,
        contactNo: contactNo ?? this.contactNo);
  }

  LinkedHashMap<String, List<TableCell>>? paymentHistoryDetails() {
    LinkedHashMap<String, List<TableCell>> paymentHistoryTableData =
        LinkedHashMap();
    paymentHistoryTableData[kLastReceiptIssuedMobileNo] = [
      TableCell(cellText: lastReceiptIssuedMobileNo ?? "")
    ];
    paymentHistoryTableData[kSOA] = [
      TableCell(cellText: kView, isHyperLink: true)
    ];
    paymentHistoryTableData[kCurrentNACHMandateStatus] = [
      TableCell(cellText: currentNACHMandateStatus ?? "")
    ];
    return paymentHistoryTableData;
  }

  @override
  List<Object?> get props => [
        payments,
        lastReceiptIssuedMobileNo,
        currentNACHMandateStatus,
        isLoading,
        status
      ];
}

class PaymentHistoryItemEntity extends Equatable {
  String? receiptNo;
  String? paymentDate;
  double? amount;
  String? paymentMode;
  String? mobileNo;
  int? paymentId;

  PaymentHistoryItemEntity(
      {this.receiptNo,
      this.paymentDate,
      this.amount,
      this.paymentMode,
      this.mobileNo,
      this.paymentId});

  PaymentHistoryItemEntity copyWith() {
    return PaymentHistoryItemEntity(
        mobileNo: mobileNo,
        amount: amount,
        paymentMode: paymentMode,
        paymentDate: paymentDate,
        receiptNo: receiptNo,
        paymentId: paymentId);
  }

  @override
  List<Object?> get props =>
      [mobileNo, amount, paymentMode, paymentDate, receiptNo, paymentId];
}
