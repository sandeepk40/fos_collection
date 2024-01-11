import "package:dartz/dartz_unsafe.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:fos_mobile_plugin/flutter_bluetooth_vt97_printer_plugin.dart";
import "../../../../../../core/collection_enums.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/app_strings.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../payment/domain/entities/denomination_entity.dart";
import "../../../../../../core/utils/date_time_helper.dart";
import "../../../domain/entities/payment_history_entity.dart";
import "../../../domain/entities/payment_receipt_entity.dart";
import "../../bloc/account_details_bloc.dart";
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
  late FlutterBluetoothVt97PrinterPlugin _flutterBluetoothVt97PrinterPlugin;

  @override
  void initState() {
    super.initState();
    try {
      _flutterBluetoothVt97PrinterPlugin = FlutterBluetoothVt97PrinterPlugin();
      _flutterBluetoothVt97PrinterPlugin
          .openDeviceConnection("5C:B6:CC:86:DF:26");
    } catch (e) {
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

  @override
  Widget build(BuildContext context) {
    bool isEnablePrintReceipt =
        enablePrintReceipt(widget.itemEntity.paymentMode ?? "");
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
                      child: Text(
                          "${context.collectionCommonLocalization.receiptNumberText} ${widget.itemEntity.receiptNo}",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                  color: context
                                      .getColor(AppColor.primary_shadow_black),
                                  fontWeight: FontWeight.bold))),
                  Text(
                      "${DateTimeHelper.changeDateFormatPaymentHistory(widget.itemEntity.paymentDate ?? "")}",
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
                        label: context.collectionCommonLocalization.modeText,
                        data: widget.itemEntity.paymentMode ?? "")),
                Expanded(
                    child: ColumnDataWidget(
                        label: context
                            .allocatedAccountLocalization.mobileNumberText,
                        data: widget.itemEntity.mobileNo ?? ""))
              ],
            ),
            SizedBox(
              height: Constants.kPadding10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Visibility(
                  visible: widget.showPrintReceipt,
                  child: Expanded(
                    child: InkWell(
                      onTap: () {
                        if(isEnablePrintReceipt){
                          onPrintReceipt(context);
                        }
                      },
                      child: Text(
                        context.allocatedAccountLocalization.printReceiptText,
                        style:
                            Theme.of(context).textTheme.labelMedium?.copyWith(
                                  color: context.getColor(isEnablePrintReceipt
                                      ? AppColor.secondary_blue
                                      : AppColor.primary_light_grey1),
                                ),
                      ),
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.showPrintReceipt,
                  child: SizedBox(
                    height: Constants.kPadding10,
                  ),
                ),
                Visibility(
                  visible: DateTimeHelper.checkDateWithinDays(
                      widget.itemEntity.paymentDate ?? "",
                      kMaxDaysToShowResendReceipt),
                  child: Expanded(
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
                              color: context.getColor(AppColor.secondary_blue),
                            ),
                      ),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  String formatString(String key, String value) {
    return '${key.padRight(30 - key.length, ' ')}: ${value}\n';
  }

  PaymentReceiptEntity receiptEntity = PaymentReceiptEntity(
      denominationList: [
        DenominationEntity("500", 29, 14500),
        DenominationEntity("50", 1, 50),
        DenominationEntity("1", 1, 1)
      ],
      instrumentDetailsENtity:
          InstrumentDetailsEntity("031894", "16/06/2023", "UBIN0564664"),
      asOnDate: "2023-10-12",
      branch: "VARANASI - LCK",
      contractNo: "500987224",
      custAddress:
          "VILL- NARAVANPUR.CHRUBEYP UR,RJAMGH, NEARMAR KALI TEMPLE,VARANASI CB.UTTAR PRADESH,Varanasi,VERANAS 1CB TLK,221104",
      custMobile: "9890473764",
      custName: "RAMVANT YADAV",
      dateTime: "16/06/2023 15:58:1",
      empName: "23239848 _ Manish Kumar Singh",
      gstinNo: "09AACH2931R121",
      outstanding: "14851",
      pymtType: "CHEQUE",
      receiptNo: "6647013352",
      receiptAmt: "14851",
      state: "Utter pradesh",
      txtInstallment: "14851.90",
      txtTotal: "14851",
      branchAddr:
          "2nd Floor,MahindraTower,GopalTirath Plaza, Op. Faizabad Road, Luckn Hal 2 26016, Faizabad' Road, .0 DO. HAL Faizabad Road (R)Lucknow M( Corp. ),LucknowTIk,Lucknow Dist,Uttar Pradesh-226016");

  void fetchDetails(PaymentReceiptEntity receiptEntity) {
    receiptBuffer = StringBuffer();
    receiptBuffer.write(formatString(kState, receiptEntity.state ?? ""));
    receiptBuffer
        .write(formatString(kContractNo, receiptEntity.contractNo ?? ""));
    receiptBuffer.write(formatString(kDate, receiptEntity.dateTime ?? ""));
    receiptBuffer.write(formatString(kReceptNo, receiptEntity.receiptNo ?? ""));
    receiptBuffer
        .write(formatString(kRcptAmt, receiptEntity.receiptAmt ?? "0"));
    receiptBuffer.write('\n');
    receiptBuffer
        .write("FOURTEEN THOUSAND EIGHT HUNDRED AND FIFTY ONE RUPEES ONLY");
    details = receiptBuffer.toString();
    transactionBuffer = StringBuffer();
    if (receiptEntity.pymtType?.contains("CASH") == true) {
      receiptEntity.denominationList?.forEach((element) {
        transactionBuffer.write(
            "${element.value} X ${element.quantity}  = ${element.total} \n");
      });
      transactionBuffer.write(formatString(
          kDenoTotal,
          (receiptEntity.denominationList
              ?.fold<double>(0, (sum, item) => sum + item.total)).toString()));
      transactionBuffer.write(formatString(
          kTotalRcptAmt,
          (receiptEntity.denominationList
              ?.fold<double>(0, (sum, item) => sum + item.total)).toString()));
    } else {
      transactionBuffer.write(formatString(
          kInstNo, receiptEntity.instrumentDetailsENtity?.instumentNo ?? ""));
      transactionBuffer.write(formatString(kInstDate,
          receiptEntity.instrumentDetailsENtity?.instumentDate ?? ""));
      transactionBuffer.write(formatString(
          kIfscCode, receiptEntity.instrumentDetailsENtity?.ifscCode ?? ""));
      transactionBuffer
          .write(formatString(kTotalRcptAmt, receiptEntity.txtTotal ?? "0"));
    }

    transactionBuffer
        .write('------------------------------------------------------\n');

    transactionBuffer
        .write(formatString(kInstallment, receiptEntity.txtInstallment ?? "0"));
    transactionBuffer
        .write(formatString(kTxtTotal, receiptEntity.txtTotal ?? "0"));
    transactionBuffer
        .write(formatString(kPymtType, receiptEntity.pymtType ?? ""));
    transactionBuffer
        .write('------------------------------------------------------');
    bottomBuffer = StringBuffer();
    bottomBuffer.write(formatString(kCustName, receiptEntity.custName ?? ""));
    bottomBuffer.write(formatString(kMobile, receiptEntity.custMobile ?? ""));
    bottomBuffer
        .write(formatString(kCustAddr, receiptEntity.custAddress ?? ""));
    bottomBuffer.write(formatString(kEmpName, receiptEntity.empName ?? ""));
    bottomBuffer.write(formatString(kCustState, receiptEntity.state ?? ""));
    bottomBuffer
        .write(formatString(kOutStand, receiptEntity.outstanding ?? ""));
    bottomBuffer.write(formatString(kAsOnDate, receiptEntity.asOnDate ?? ""));
    bottomBuffer.write(formatString(kReceptNo, "---------------------"));
    bottomBuffer.write(formatString(kRcptAmt, "---------------------"));
    bottomBuffer.write(formatString(kContNo, "---------------------"));
    bottomBuffer.write("  ");

    trans_details = transactionBuffer.toString();
    bottom_details = bottomBuffer.toString();
  }

  Future<void> onPrintReceipt(BuildContext context) async {
    fetchDetails(receiptEntity);

    try {
      _flutterBluetoothVt97PrinterPlugin.printData("    ", 2, 1, 1);
      _flutterBluetoothVt97PrinterPlugin.printData("    ", 2, 1, 1);
      _flutterBluetoothVt97PrinterPlugin.printData(kMahindraFINANCE, 2, 1, 1);
      _flutterBluetoothVt97PrinterPlugin.printData(" ", 2, 1, 1);
      _flutterBluetoothVt97PrinterPlugin.printData(
          " DUPLICATE - ACCOUNT", 1, 1, 0);
      _flutterBluetoothVt97PrinterPlugin.printData(
          "$kMahindraFINANCE : (27366843287473847) ", 1, 1, 0);
      _flutterBluetoothVt97PrinterPlugin.printData(kSubHead, 1, 1, 0);

      _flutterBluetoothVt97PrinterPlugin.printData(
          "$kBRANCH           : VARANASI - LCK ", 1, 1, 0);

      _flutterBluetoothVt97PrinterPlugin.printData(
          "RECEIPT (Regular)", 1, 1, 0);
      _flutterBluetoothVt97PrinterPlugin.printData(
          '------------------------------------------------------', 2, 1, 0);
      _flutterBluetoothVt97PrinterPlugin.printData(details, 1, 1, 0);
      _flutterBluetoothVt97PrinterPlugin.printData(
          '------------------------------------------------------', 2, 1, 0);
      _flutterBluetoothVt97PrinterPlugin.printData(
          kTransactionDetails, 1, 1, 1);
      _flutterBluetoothVt97PrinterPlugin.printData(
          '------------------------------------------------------', 2, 1, 0);
      _flutterBluetoothVt97PrinterPlugin.printData(trans_details, 1, 1, 0);
      _flutterBluetoothVt97PrinterPlugin.printData(bottom_details, 1, 1, 0);

      _flutterBluetoothVt97PrinterPlugin.printData(kCustExecutiveSign, 1, 1, 1);
      _flutterBluetoothVt97PrinterPlugin.printData(kPlaceOfBusiness, 1, 1, 0);
      _flutterBluetoothVt97PrinterPlugin.printData(
          receiptEntity.branchAddr ?? "", 1, 1, 0);

      _flutterBluetoothVt97PrinterPlugin.printData(
          " ${receiptEntity.gstinNo}", 1, 1, 0);
      _flutterBluetoothVt97PrinterPlugin.printData(kDeclaration, 1, 1, 0);
      _flutterBluetoothVt97PrinterPlugin.printData("    ", 2, 1, 1);
      _flutterBluetoothVt97PrinterPlugin.printQRCode(
          "https://do_qr_uat.mahindrafs.com:8081/UI/ValidateQR.aspx?Flag=RT&QRCode=<key>");
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void onResendReceipt(BuildContext context) {
    context
        .read<AccountDetailsBloc>()
        .add(ResendReceiptEvent(paymentHistoryItemEntity: widget.itemEntity));
  }

  bool enablePrintReceipt(String paymentMode) {
    return kShowPrintReceiptModes
        .any((mode) => mode.toLowerCase() == paymentMode.toLowerCase());
  }
}
