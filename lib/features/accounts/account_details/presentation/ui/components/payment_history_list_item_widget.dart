import "package:dartz/dartz_unsafe.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_bluetooth_vt97_printer_plugin/flutter_bluetooth_vt97_printer_plugin.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../payment/domain/entities/denomination_entity.dart";
import "../../../domain/entities/payment_history_entity.dart";
import "../../../domain/entities/payment_receipt_entity.dart";
import "../../bloc/account_details_bloc.dart";
import "column_data_widget.dart";

class PaymentHistoryListItemWidget extends StatefulWidget {
  PaymentHistoryListItemWidget(
      {super.key, required this.itemEntity, required this.showPrintReceipt});
  final PaymentHistoryItemEntity itemEntity;
  final bool showPrintReceipt;

  @override
  State<PaymentHistoryListItemWidget> createState() =>
      _PaymentHistoryListItemWidgetState();
}

class _PaymentHistoryListItemWidgetState
    extends State<PaymentHistoryListItemWidget> {
  final _flutterBluetoothVt97PrinterPlugin =
      FlutterBluetoothVt97PrinterPlugin();

  @override
  void initState() {
    super.initState();
    try {
      _flutterBluetoothVt97PrinterPlugin
          .openDeviceConnection("5C:B6:CC:86:DF:26");
    }catch(e){
      debugPrint(e.toString());
    }
  }

  @override
  void dispose() {
    _flutterBluetoothVt97PrinterPlugin.disconnectDevice();
    super.dispose();
  }

  String details = '';

  String trans_details = '';
  String bottom_details = '';

  late StringBuffer receiptBuffer, transactionBuffer, bottomBuffer;

  late AccountDetailsBloc block;

  @override
  Widget build(BuildContext context) {
    block = context.read<AccountDetailsBloc>();
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Constants.kBorderRadius4),
        boxShadow: [
          BoxShadow(
            color: context
                .getColor(AppColor.primary_background_white)
                .withOpacity(0.1),
            blurRadius: Constants.kBorderRadius10,
          ),
        ],
        border: Border.all(
            color: context.getColor(
          AppColor.primary_light_grey1,
        )),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Constants.kPadding10),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: Constants.kPadding10),
              child: Row(
                children: [
                  Expanded(
                      child: Text("${context.collectionCommonLocalization.receiptNumberText} ${widget.itemEntity.receiptNo}",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                  color: context
                                      .getColor(AppColor.primary_shadow_black),
                                  fontWeight: FontWeight.bold))),
                  Text("${widget.itemEntity.paymentDate}",
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color:
                                context.getColor(AppColor.primary_shadow_black),
                          ))
                ],
              ),
            ),
            Divider(
              color: context.getColor(AppColor.primary_light_grey1),
              thickness: 1,
              height: 1,
            ),
            SizedBox(
              height: Constants.kBorderRadius10,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ColumnDataWidget(
                      label: context.allocatedAccountLocalization.amountText,
                      data: CommonUtils.formatAmountWithCommas(
                          widget.itemEntity.amount ?? 0.00)),
                ),
                Expanded(
                    child: ColumnDataWidget(
                        label: context.collectionCommonLocalization.modeText, data: widget.itemEntity.paymentMode ?? "")),
                Expanded(
                    child: ColumnDataWidget(
                        label: context.allocatedAccountLocalization.mobileNumberText, data: widget.itemEntity.mobileNo ?? ""))
              ],
            ),
            SizedBox(
              height: Constants.kPadding10,
            ),
            Visibility(
                visible: widget.showPrintReceipt,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          onPrintReceipt(context);
                        },
                        child: Text(
                          context.allocatedAccountLocalization.printReceiptText,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                color:
                                    context.getColor(AppColor.secondary_blue),
                              ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: Constants.kPadding10,
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          onResendReceipt(context);
                        },
                        child: Text(
                          context.allocatedAccountLocalization.resendReceiptText,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                color:
                                    context.getColor(AppColor.secondary_blue),
                              ),
                        ),
                      ),
                    )
                  ],
                ))
          ],
        ),
      ),
    );
  }

  String formatString(String key, String value) {
    return '${key.padRight(30 - key.length, ' ')}: ${value}\n';
  }

  PaymentReceiptEntity receiptEntity = PaymentReceiptEntity(
      denominationList: [DenominationEntity("500", 29, 14500),DenominationEntity("50", 1, 50),DenominationEntity("1", 1, 1)],
      instrumentDetailsENtity: InstrumentDetailsEntity("031894","16/06/2023","UBIN0564664"),
      asOnDate: "2023-10-12",
      branch: "VARANASI - LCK",
      contractNo: "500987224",
      custAddress: "VILL- NARAVANPUR.CHRUBEYP UR,RJAMGH, NEARMAR KALI TEMPLE,VARANASI CB.UTTAR PRADESH,Varanasi,VERANAS 1CB TLK,221104",
      custMobile: "9890473764",
      custName: "RAMVANT YADAV",
      dateTime: "16/06/2023 15:58:1",
      empName: "23239848 _ Manish Kumar Singh",
      gstinNo:"09AACH2931R121",
      outstanding: "14851",
      pymtType:"CHEQUE" ,
      receiptNo: "6647013352",
      receiptAmt:"14851",
      state: "Utter pradesh",
      txtInstallment: "14851.90",
      txtTotal: "14851",
      branchAddr: "2nd Floor,MahindraTower,GopalTirath Plaza, Op. Faizabad Road, Luckn Hal 2 26016, Faizabad' Road, .0 DO. HAL Faizabad Road (R)Lucknow M( Corp. ),LucknowTIk,Lucknow Dist,Uttar Pradesh-226016");

  void fetchDetails(PaymentReceiptEntity receiptEntity) {

    const String state = "STATE ";
    const String contractNo = "CONTRACT # ";
    const String date = "DATE ";
    const String receptNo = "RCPT #";
    const String rcptAmt = "RCPT AMT";
    const String denoTotal = "DENO TOT";
    const String totalRcptAmt = "TOTAL RCPT AMT";
    const String instNo = "INST NO";
    const String instDate = "INST DT";
    const String ifscCode = "IFSC CODE";

    const String installment = "INSTALLMENT";
    const String txtTotal = "TXN TOT";
    const String pymtType = "PYMT TYP";
    const String custName = "CUST NAME";
    const String mobile = "MOBILE";
    const String custAddr = "CUST ADDR";
    const String empName = "EMP NAME";
    const String custState = "CUST STATE";
    const String outStand = "OUTSTAND";
    const String asOnDate = "As on Date ";
    const String contNo = "CONT #";

    receiptBuffer = StringBuffer();
    receiptBuffer.write(formatString(state, receiptEntity.state ?? ""));
    receiptBuffer.write(formatString( contractNo, receiptEntity.contractNo ?? ""));
    receiptBuffer.write(formatString(date, receiptEntity.dateTime ?? ""));
    receiptBuffer.write(formatString(receptNo, receiptEntity.receiptNo ?? ""));
    receiptBuffer.write(formatString(rcptAmt, receiptEntity.receiptAmt ?? "0"));
    receiptBuffer.write('\n');
    receiptBuffer.write("FOURTEEN THOUSAND EIGHT HUNDRED AND FIFTY ONE RUPEES ONLY");
    details = receiptBuffer.toString();
    transactionBuffer = StringBuffer();
    if(receiptEntity.pymtType?.contains("CASH")==true){
      receiptEntity.denominationList?.forEach((element) {
        transactionBuffer.write("${element.value} X ${element.quantity}  = ${element.total} \n");
      });
      transactionBuffer.write(formatString(denoTotal,(receiptEntity.denominationList?.fold<double>(0, (sum, item) => sum + item.total)).toString()));
      transactionBuffer.write(formatString(totalRcptAmt,(receiptEntity.denominationList?.fold<double>(0, (sum, item) => sum + item.total)).toString()));
    }else {
      transactionBuffer.write(formatString(instNo, receiptEntity.instrumentDetailsENtity?.instumentNo ?? ""));
      transactionBuffer.write(formatString(instDate, receiptEntity.instrumentDetailsENtity?.instumentDate ?? ""));
      transactionBuffer.write(formatString(ifscCode,  receiptEntity.instrumentDetailsENtity?.ifscCode ?? ""));
      transactionBuffer.write(formatString(totalRcptAmt, receiptEntity.txtTotal?? "0"));

    }

    transactionBuffer.write('---------------------------------------\n');


    transactionBuffer.write(formatString(installment, receiptEntity.txtInstallment?? "0"));
    transactionBuffer.write(formatString(txtTotal, receiptEntity.txtTotal ?? "0"));
    transactionBuffer.write(
        formatString(pymtType, receiptEntity.pymtType ?? ""));
    transactionBuffer.write('---------------------------------------');
    bottomBuffer = StringBuffer();
    bottomBuffer.write(formatString(custName,receiptEntity.custName ?? ""));
    bottomBuffer.write(formatString(mobile,receiptEntity.custMobile ?? ""));
    bottomBuffer.write(formatString(custAddr, receiptEntity.custAddress ?? ""));
    bottomBuffer.write(formatString(empName, receiptEntity.empName ?? ""));
    bottomBuffer.write(formatString(custState, receiptEntity.state ?? ""));
    bottomBuffer.write(formatString(outStand, receiptEntity.outstanding ?? "" ));
    bottomBuffer.write(formatString(asOnDate, receiptEntity.asOnDate ?? ""));
    bottomBuffer.write(formatString(receptNo, "---------------------"));
    bottomBuffer.write(formatString(rcptAmt, "---------------------"));
    bottomBuffer.write(formatString(contNo, "---------------------"));

    trans_details = transactionBuffer.toString();
    bottom_details = bottomBuffer.toString();
  }

  Future<void> onPrintReceipt(BuildContext context) async {
    fetchDetails(receiptEntity);

    const String placeOfBusiness ="PRINCIPAL PLACE FOR BUSI:";
    const String declaration = "Receipt is subject to actual realisation of payment and in case of litigated contact without prejudice.";
    const String GSTINNo = "GSTIN NO: ";
    const String MahindraFINANCE = "Mahindra FINANCE";
    const String BRANCH = "BRANCH";
    const String transactionDetails = "TRANSACTION DETAILS";
    const String custExecutiveSign = "Customer Sign                Executive Sign";
    const String subHead =
        "First Floor,Sri Das Foundation Building S 20/51 -5 & Sb 20/52-4 , CANTT, MALL RTT MALL ROAD, Above Ubi Bank, VARANASI M ";
try {

  _flutterBluetoothVt97PrinterPlugin.printData("    ", 2, 1, 1);
  _flutterBluetoothVt97PrinterPlugin.printData("    ", 2, 1, 1);
  _flutterBluetoothVt97PrinterPlugin.printData(MahindraFINANCE, 2, 1, 1);
  _flutterBluetoothVt97PrinterPlugin.printData(" ", 2, 1, 1);
  _flutterBluetoothVt97PrinterPlugin.printData(
      " DUPLICATE - ACCOUNT", 1, 1, 0);
  _flutterBluetoothVt97PrinterPlugin.printData(
      "$MahindraFINANCE : (27366843287473847) ", 1, 1, 0);
  _flutterBluetoothVt97PrinterPlugin.printData(subHead, 1, 1, 0);

  _flutterBluetoothVt97PrinterPlugin.printData(
      "$BRANCH           : VARANASI - LCK ", 1, 1, 0);

  _flutterBluetoothVt97PrinterPlugin.printData("RECEIPT (Regular)", 1, 1, 0);
  _flutterBluetoothVt97PrinterPlugin.printData(
      '---------------------------------------', 2, 1, 0);
  _flutterBluetoothVt97PrinterPlugin.printData(details, 1, 1, 0);
  _flutterBluetoothVt97PrinterPlugin.printData(
      '---------------------------------------', 2, 1, 0);
  _flutterBluetoothVt97PrinterPlugin.printData(transactionDetails, 1, 1, 1);
  _flutterBluetoothVt97PrinterPlugin.printData(
      '---------------------------------------', 2, 1, 0);
  _flutterBluetoothVt97PrinterPlugin.printData(trans_details, 1, 1, 0);
  _flutterBluetoothVt97PrinterPlugin.printData(bottom_details, 1, 1, 0);

  _flutterBluetoothVt97PrinterPlugin.printData(custExecutiveSign, 1, 1, 1);
  _flutterBluetoothVt97PrinterPlugin.printData(placeOfBusiness, 1, 1, 0);
  _flutterBluetoothVt97PrinterPlugin.printData(receiptEntity.branchAddr ?? "", 1, 1, 0);

  _flutterBluetoothVt97PrinterPlugin.printData(" ${receiptEntity.gstinNo}", 1, 1, 0);
  _flutterBluetoothVt97PrinterPlugin.printData( declaration
      ,
      1,
      1,
      0);
  _flutterBluetoothVt97PrinterPlugin.printData("    ", 2, 1, 1);
  _flutterBluetoothVt97PrinterPlugin.printQRCode(
      "https://do_qr_uat.mahindrafs.com:8081/UI/ValidateQR.aspx?Flag=RT&QRCode=<key>");
}catch(e){
  debugPrint(e.toString());
}
  }

  void onResendReceipt(BuildContext context) {}
}
