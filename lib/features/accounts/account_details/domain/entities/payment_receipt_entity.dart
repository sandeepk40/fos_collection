import "../../../../payment/domain/entities/denomination_entity.dart";
import "../../../../payment/presentation/ui/collect_payment_screen.dart";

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
  InstrumentDetailsEntity? instrumentDetailsENtity;
  String? custName;
  String? custMobile;
  String? custAddress;
  String? empName;
  String? outstanding;
  String? asOnDate;
  String? gstinNo;
  String? branchAddr;

  PaymentReceiptEntity(
      {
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
        this.instrumentDetailsENtity,
        this.custName,
        this.custMobile,
        this.custAddress,
        this.empName,
        this.outstanding,
        this.asOnDate,
        this.gstinNo,
        this.branchAddr,
       });
}

class InstrumentDetailsEntity {
  String instumentNo;
  String instumentDate;
  String ifscCode;
  InstrumentDetailsEntity(this.instumentNo,this.instumentDate,this.ifscCode);

}
