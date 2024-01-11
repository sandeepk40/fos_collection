import "package:fos_collection/features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "package:intl/intl.dart";

import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/user/domain/entities/user_info_entity.dart";
import "../../data/model/payment_history_response_model.dart";
import "account_details_entity.dart";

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

  PaymentReceiptEntity({
    this.branch,
    this.state,
    this.hdrKey,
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
  });


PaymentReceiptEntity copy(
  PaymentHistoryEntity paymentHistoryEntity,
  PaymentHistoryItemEntity itemEntity,
  AllocatedAccountDataEntity accountEntity,
    UserInfoEntity userInfoEntity,
) {
  return PaymentReceiptEntity(
    branch: paymentHistoryEntity.branch,
    state: paymentHistoryEntity.status,
    hdrKey: "",
    macNo: "",
    contractNo: itemEntity.mobileNo,
    dateTime: itemEntity.paymentDate,
    receiptNo: itemEntity.receiptNo,
    receiptAmt: itemEntity.amount.toString(),
    txtInstallment: '${itemEntity.transactionDetails?.first?.value ?? "0.0"}',
    txtTotal: itemEntity.amount.toString(),
    pymtType: itemEntity.paymentMode ?? "",
    denominationList: itemEntity.denominationList,
    instrumentDetailsEntity: InstrumentDetailsEntity(
        itemEntity.instrumentNo ?? "",
        itemEntity.instrumentDate ?? "",
        itemEntity.ifscCode ?? ""),
    custName: accountEntity.allocatedAccounts.first.customerName,
    custMobile: itemEntity.mobileNo,
    custAddress: accountEntity.allocatedAccounts.first.addressEntity?.first.address() ?? "",
    empName: '${userInfoEntity.name}  ${userInfoEntity.empCode}',
    outstanding: itemEntity.amount.toString(),
    asOnDate: DateFormat('yyyy-MM-dd').format(DateTime.now()),
    gstinNo: paymentHistoryEntity.gstinnumber,
    branchAddr: paymentHistoryEntity.mahindraFinanceBranchAddress,
  );
}
}
class InstrumentDetailsEntity {
  String instumentNo;
  String instumentDate;
  String ifscCode;
  InstrumentDetailsEntity(this.instumentNo, this.instumentDate, this.ifscCode);
}
