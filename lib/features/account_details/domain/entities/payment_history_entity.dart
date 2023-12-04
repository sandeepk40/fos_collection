import "dart:collection";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";
import 'package:fos_collection/core/constants/app_strings.dart';

class PaymentHistoryEntity {
  List<PaymentHistoryItemEntity>? payments;
  String? lastReceiptIssuedMobileNo;
  String? currentNACHMandateStatus;
  bool? isLoading;

  PaymentHistoryEntity(
      {this.payments,
      this.lastReceiptIssuedMobileNo,
      this.currentNACHMandateStatus,
      this.isLoading = false});

  PaymentHistoryEntity copyWith(
      {List<PaymentHistoryItemEntity>? payments,
      String? lastReceiptIssuedMobileNo,
      String? currentNACHMandateStatus,
      bool? isLoading}) {
    return PaymentHistoryEntity(
        currentNACHMandateStatus:
            currentNACHMandateStatus ?? this.currentNACHMandateStatus,
        lastReceiptIssuedMobileNo:
            lastReceiptIssuedMobileNo ?? this.lastReceiptIssuedMobileNo,
        payments: payments ?? this.payments,
        isLoading: isLoading ?? this.isLoading);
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
}

class PaymentHistoryItemEntity {
  String? receiptNo;
  String? receiptDate;
  double? paymentAmount;
  String? paymentMode;
  String? mobileNo;

  PaymentHistoryItemEntity(
      {this.receiptNo,
      this.receiptDate,
      this.paymentAmount,
      this.paymentMode,
      this.mobileNo});

  PaymentHistoryItemEntity copyWith() {
    return PaymentHistoryItemEntity(
        mobileNo: mobileNo,
        paymentAmount: paymentAmount,
        paymentMode: paymentMode,
        receiptDate: receiptDate,
        receiptNo: receiptNo);
  }
}
