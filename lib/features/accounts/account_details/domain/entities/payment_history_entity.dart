import "dart:collection";
import "package:equatable/equatable.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../data/model/payment_history_response_model.dart";
import "../../presentation/ui/components/table_widget.dart";

class PaymentHistoryEntity extends Equatable {
  List<PaymentHistoryItemEntity>? payments;
  String? lastReceiptIssuedMobileNo;
  String? currentNACHMandateStatus;
  bool? isLoading;
  String? status;
  String? state;
  String? contactNo;
  String? hpaNo;
  String? principalPlaceForBusiness;
  String? mahindraFinanceBranchAddress;
  String? branch;
  String? gstinnumber;

  PaymentHistoryEntity(
      {this.payments,
      this.lastReceiptIssuedMobileNo,
      this.currentNACHMandateStatus,
      this.isLoading = false,
      this.status,
      this.state,
      this.hpaNo,
      this.contactNo,
      this.principalPlaceForBusiness,
      this.mahindraFinanceBranchAddress,
      this.branch,
      this.gstinnumber,
      });

  PaymentHistoryEntity copyWith(
      {List<PaymentHistoryItemEntity>? payments,
      String? lastReceiptIssuedMobileNo,
      String? currentNACHMandateStatus,
      bool? isLoading,
      String? status,
      String? state,
      String? contactNo,
      String? hpaNo,
      String? principalPlaceForBusiness,
      String? mahindraFinanceBranchAddress,
      String? branch,
      String? gstinnumber}) {
    return PaymentHistoryEntity(
        currentNACHMandateStatus:
            currentNACHMandateStatus ?? this.currentNACHMandateStatus,
        lastReceiptIssuedMobileNo:
            lastReceiptIssuedMobileNo ?? this.lastReceiptIssuedMobileNo,
        payments: payments ?? this.payments,
        isLoading: isLoading ?? this.isLoading,
        status: status ?? this.status,
        state: state ?? this.state,
        hpaNo: hpaNo ?? this.hpaNo,
        contactNo: contactNo ?? this.contactNo,
      branch: branch ?? this.branch,
      gstinnumber: gstinnumber ?? this.gstinnumber,
      mahindraFinanceBranchAddress: mahindraFinanceBranchAddress ?? this.mahindraFinanceBranchAddress,
      principalPlaceForBusiness: principalPlaceForBusiness ?? this.principalPlaceForBusiness
    );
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
  late int? paymentId;
  late String? receiptNo;
  late double? amount;
  late String? paymentDate;
  late String? paymentMode;
  late List<DenominationEntity>? denominationList;
  late String? mobileNo;
  late String? instrumentNo;
  late String? instrumentDate;
  late String? ifscCode;
  late List<TransactionType>? transactionDetails;


  PaymentHistoryItemEntity(
      {this.paymentId,
        this.receiptNo,
        this.amount,
        this.paymentDate,
        this.paymentMode,
        this.denominationList,
        this.mobileNo,
        this.instrumentNo,
        this.instrumentDate,
        this.ifscCode,
        this.transactionDetails,});

  PaymentHistoryItemEntity copyWith() {
    return PaymentHistoryItemEntity(
      paymentId:paymentId,
      receiptNo:receiptNo,
      amount:amount,
      paymentDate:paymentDate,
      paymentMode:paymentMode,
      denominationList:denominationList,
      mobileNo:mobileNo,
      instrumentNo:instrumentNo,
      instrumentDate:instrumentDate,
      ifscCode:ifscCode,
      transactionDetails:transactionDetails,);
  }

  @override
  List<Object?> get props =>
      [paymentId,
        receiptNo,
        amount,
        paymentDate,
        paymentMode,
        denominationList,
        mobileNo,
        instrumentNo,
        instrumentDate,
        ifscCode,
        transactionDetails,];
}
