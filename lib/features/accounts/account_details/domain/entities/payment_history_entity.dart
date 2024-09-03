import "dart:collection";
import "package:equatable/equatable.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../data/model/payment_history_response_model.dart";
import "../../presentation/ui/components/table_widget.dart";
import "package:intl/intl.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";

class PaymentHistoryEntity extends Equatable {
  List<PaymentHistoryItemEntity>? payments;
  String? lastReceiptIssuedMobileNo;
  String? currentNACHMandateStatus;
  NachCurrentStatusTypes? nachCurrentStatusTypes;
  bool? isLoading;
  String? status;
  String? state;
  String? contactNo;
  String? hpaNo;
  String? principalPlaceForBusiness;
  String? mahindraFinanceBranchAddress;
  String? branch;
  String? gstinnumber;
  String? userId;
  String? accountHolderName;
  String? accountNumber;
  String? ifscCode;
  String? refundAmount;
  String? receiptHeaderKey;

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
      this.userId,
      this.nachCurrentStatusTypes,
      this.accountNumber,
      this.accountHolderName,
      this.ifscCode,
      this.refundAmount,
      this.receiptHeaderKey});

  PaymentHistoryEntity copyWith({
    List<PaymentHistoryItemEntity>? payments,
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
    String? userId,
    NachCurrentStatusTypes? nachCurrentStatusTypes,
    String? refundAmount,
    String? receiptHeaderKey,
    String? gstinnumber,
    String? accountNumber,
    String? accountHolderName,
    String? ifscCode,
  }) {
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
      userId: userId ?? this.userId,
      gstinnumber: gstinnumber ?? this.gstinnumber,
      refundAmount: refundAmount ?? this.refundAmount,
      receiptHeaderKey: receiptHeaderKey ?? this.receiptHeaderKey,
      mahindraFinanceBranchAddress:
          mahindraFinanceBranchAddress ?? this.mahindraFinanceBranchAddress,
      nachCurrentStatusTypes:
          nachCurrentStatusTypes ?? this.nachCurrentStatusTypes,
      principalPlaceForBusiness:
          principalPlaceForBusiness ?? this.principalPlaceForBusiness,
      accountNumber: accountNumber ?? this.accountNumber,
      accountHolderName: accountHolderName ?? this.accountHolderName,
      ifscCode: ifscCode ?? this.ifscCode,
    );
  }

  String getMaskedNumber(String mobileNo) {
    if (RegExp(AllocatedAccountsConstants.kMobileNumberRegXText)
        .hasMatch(mobileNo)) {
      return "$kMaskingString${mobileNo.substring(6)}";
    }
    return mobileNo;
  }

  LinkedHashMap<String, List<TableCell>>? paymentHistoryDetails() {
    LinkedHashMap<String, List<TableCell>> paymentHistoryTableData =
        LinkedHashMap();
    paymentHistoryTableData[kLastReceiptIssuedMobileNo] = [
      TableCell(cellText: getMaskedNumber(lastReceiptIssuedMobileNo ?? "")),
      TableCell(cellText: "")
    ];
    paymentHistoryTableData[kSOA] = [
      TableCell(cellText: kView, isHyperLink: true),
      TableCell(cellText: "")
    ];
    paymentHistoryTableData[kCurrentNACHMandateStatus] = [
      TableCell(
          cellText: currentNACHMandateStatus != null &&
                  (currentNACHMandateStatus?.isNotEmpty ?? false)
              ? (currentNACHMandateStatus)?.capitalizeWithLowercase() ??
                  kInActive
              : kInActive),
      TableCell(cellText: getNachHyperLinkButtonTitle(), isHyperLink: true)
    ];
    return paymentHistoryTableData;
  }

  String getNachHyperLinkButtonTitle() {
    switch (nachCurrentStatusTypes) {
      case NachCurrentStatusTypes.active:
        return "";
      case NachCurrentStatusTypes.rejected:
        return kRectify;
      case NachCurrentStatusTypes.declined:
      case NachCurrentStatusTypes.pending:
        return kContinue;
      default:
        return kRegister;
    }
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
  late String? receiptHeaderKey;
  late List<DenominationEntity>? denominationList;
  late String? mobileNo;
  late String? instrumentNo;
  late String? instrumentDate;
  late String? ifscCode;
  late bool? isReceiptPrintable;
  late String? refundAmount;
  late List<TransactionType>? transactionDetails;
  late String? status;
  late bool? hasError;

  PaymentHistoryItemEntity(
      {this.paymentId,
      this.receiptNo,
      this.amount,
      this.paymentDate,
      this.paymentMode,
      this.denominationList,
      this.mobileNo,
      this.instrumentNo,
      this.receiptHeaderKey,
      this.instrumentDate,
      this.refundAmount,
      this.ifscCode,
      this.isReceiptPrintable,
      this.transactionDetails,
      this.status,
      this.hasError});

  PaymentHistoryItemEntity copyWith() {
    return PaymentHistoryItemEntity(
        paymentId: paymentId,
        receiptNo: receiptNo,
        amount: amount,
        paymentDate: paymentDate,
        paymentMode: paymentMode,
        receiptHeaderKey: receiptHeaderKey,
        refundAmount: refundAmount,
        denominationList: denominationList,
        mobileNo: mobileNo,
        instrumentNo: instrumentNo,
        instrumentDate: instrumentDate,
        ifscCode: ifscCode,
        transactionDetails: transactionDetails,
        isReceiptPrintable: isReceiptPrintable,
        status: status,
        hasError: hasError);
  }

  @override
  List<Object?> get props => [
        paymentId,
        receiptNo,
        amount,
        paymentDate,
        paymentMode,
        isReceiptPrintable,
        denominationList,
        mobileNo,
        instrumentNo,
        instrumentDate,
        ifscCode,
        transactionDetails,
        receiptHeaderKey,
        status,
        hasError,
        refundAmount
      ];
}

class PaymentReceiptEntity {
  String? branch;
  String? state;
  String? hdrKey;
  String? macNo;
  String? contractNo;
  String? dateTime;
  String? receiptNo;
  String? receiptAmt;
  String? txtInstallment;
  String? txtTotal;
  String? pymtType;
  List<DenominationEntity>? denominationList;
  InstrumentDetailsEntity? instrumentDetailsEntity;
  String? custName;
  String? custMobile;
  String? custAddress;
  String? empName;
  String? outstanding;
  String? asOnDate;
  String? gstinNo;
  String? branchAddr;
  String? qrCodeData;
  String? accountType;
  String? refundAmount;

  PaymentReceiptEntity({
    this.branch,
    this.state,
    this.hdrKey,
    this.refundAmount,
    this.macNo,
    this.contractNo,
    this.dateTime,
    this.receiptNo,
    this.receiptAmt,
    this.txtInstallment,
    this.txtTotal,
    this.pymtType,
    this.denominationList,
    this.instrumentDetailsEntity,
    this.custName,
    this.custMobile,
    this.custAddress,
    this.empName,
    this.outstanding,
    this.asOnDate,
    this.gstinNo,
    this.branchAddr,
    this.qrCodeData,
    this.accountType,
  });

  PaymentReceiptEntity copy(
    PaymentHistoryEntity paymentHistoryEntity,
    PaymentHistoryItemEntity itemEntity,
    AllocatedAccountEntity accountEntity,
    UserInfoEntity userInfoEntity,
    String? encryptedValue,
  ) {
    return PaymentReceiptEntity(
      branch: paymentHistoryEntity.branch,
      state: paymentHistoryEntity.state,
      hdrKey: itemEntity.receiptHeaderKey,
      macNo: "",
      refundAmount: itemEntity.refundAmount,
      contractNo: paymentHistoryEntity.hpaNo,
      dateTime: itemEntity.paymentDate,
      receiptNo: itemEntity.receiptNo,
      receiptAmt: itemEntity.amount.toString(),
      txtInstallment:
          "${itemEntity.transactionDetails?.isNotEmpty == true ? itemEntity.transactionDetails?.first.value : 0.0}",
      txtTotal: itemEntity.amount.toString(),
      pymtType: itemEntity.paymentMode ?? "",
      denominationList: itemEntity.denominationList,
      instrumentDetailsEntity: InstrumentDetailsEntity(
          itemEntity.instrumentNo ?? "",
          itemEntity.instrumentDate ?? "",
          itemEntity.ifscCode ?? ""),
      custName: accountEntity.customerName,
      custMobile: itemEntity.mobileNo,
      qrCodeData: encryptedValue,
      custAddress: accountEntity.addressEntity?.first.address() ?? "",
      empName: "${userInfoEntity.name}  ${userInfoEntity.empCode}",
      outstanding: itemEntity.amount.toString(),
      asOnDate: DateFormat(DateFormater.ddMMyyyyHHmmss).format(DateTime.now()),
      gstinNo: paymentHistoryEntity.gstinnumber,
      branchAddr: paymentHistoryEntity.mahindraFinanceBranchAddress,
      accountType: accountEntity.accountType,
    );
  }
}

class InstrumentDetailsEntity {
  String instumentNo;
  String instumentDate;
  String ifscCode;
  InstrumentDetailsEntity(this.instumentNo, this.instumentDate, this.ifscCode);
}
