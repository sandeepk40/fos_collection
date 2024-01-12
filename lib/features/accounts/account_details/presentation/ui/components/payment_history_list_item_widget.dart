import "dart:ffi";

import "package:dartz/dartz_unsafe.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:fos_mobile_plugin/flutter_bluetooth_vt97_printer_plugin.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/app_strings.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../../payment/domain/entities/denomination_entity.dart";
import "../../../../../../core/utils/date_time_helper.dart";
import "../../../domain/entities/payment_history_entity.dart";
import "../../../domain/entities/payment_receipt_entity.dart";
import "../../bloc/account_details_bloc.dart";
import "column_data_widget.dart";
import "package:permission_handler/permission_handler.dart"
as permission_package;

class PaymentHistoryListItemWidget extends StatefulWidget {
  PaymentHistoryListItemWidget(
      {super.key, required this.paymentHistoryEntity, required this.itemEntity, required this.showPrintReceipt});
  final PaymentHistoryItemEntity itemEntity;
  final bool showPrintReceipt;

  PaymentHistoryEntity paymentHistoryEntity;

  @override
  State<PaymentHistoryListItemWidget> createState() =>
      _PaymentHistoryListItemWidgetState();
}

class _PaymentHistoryListItemWidgetState
    extends State<PaymentHistoryListItemWidget> {
  late FlutterBluetoothVt97PrinterPlugin _flutterBluetoothVt97PrinterPlugin ;

  @override
  void initState() {
    super.initState();
    try {
      debugPrint(widget.itemEntity.toString());
      _flutterBluetoothVt97PrinterPlugin =
          FlutterBluetoothVt97PrinterPlugin();
      if(widget.showPrintReceipt) {
        _flutterBluetoothVt97PrinterPlugin?.openDeviceConnection(
            "5C:B6:CC:86:DF:26");
      }
    }catch(e){
      debugPrint(e.toString());
    }
  }
  Future<bool> askPermission(BuildContext context) async{
    List<permission_package.Permission> permissions = [];
    permissions.add(permission_package.Permission.bluetoothScan);
    permissions.add(permission_package.Permission.bluetoothConnect);

    Map<permission_package.Permission, permission_package.PermissionStatus>
    statuses = await permissions.request();

    if(statuses.entries.first.value.isGranted == true){
          onPrintReceipt(context);
    }
    return true;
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
                        label: context.collectionCommonLocalization.modeText, data: widget.itemEntity.paymentMode ?? "")),
                Expanded(
                    child: ColumnDataWidget(
                        label: context.allocatedAccountLocalization.mobileNumberText, data: widget.itemEntity.mobileNo ?? ""))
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
                        askPermission(context);
                      },
                      child: Text(
                        context.allocatedAccountLocalization.printReceiptText,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                              color: context.getColor(AppColor.secondary_blue),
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


  void fetchDetails(PaymentReceiptEntity receiptEntity) {
    receiptBuffer = StringBuffer();
    receiptBuffer.write(formatString(kState, receiptEntity.state ?? ""));
    receiptBuffer.write(formatString( kContractNo, receiptEntity.contractNo ?? ""));
    receiptBuffer.write(formatString(kDate, receiptEntity.dateTime ?? ""));
    receiptBuffer.write(formatString(kReceptNo, receiptEntity.receiptNo ?? ""));
    receiptBuffer.write(formatString(kRcptAmt, receiptEntity.receiptAmt ?? "0"));
    receiptBuffer.write('\n');
    receiptBuffer.write("FOURTEEN THOUSAND EIGHT HUNDRED AND FIFTY ONE RUPEES ONLY");
    details = receiptBuffer.toString();
    transactionBuffer = StringBuffer();
    if(receiptEntity.pymtType?.contains("CASH")==true){
      receiptEntity.denominationList?.forEach((element) {
        transactionBuffer.write("${element.value} X ${element.quantity}  = ${element.total} \n");
      });
      transactionBuffer.write(formatString(kDenoTotal,(receiptEntity.denominationList?.fold<double>(0, (sum, item) => sum + item.total)).toString()));
      transactionBuffer.write(formatString(kTotalRcptAmt,(receiptEntity.denominationList?.fold<double>(0, (sum, item) => sum + item.total)).toString()));
    }else {
      transactionBuffer.write(formatString(kInstNo, receiptEntity.instrumentDetailsEntity?.instumentNo ?? ""));
      transactionBuffer.write(formatString(kInstDate, receiptEntity.instrumentDetailsEntity?.instumentDate ?? ""));
      transactionBuffer.write(formatString(kIfscCode,  receiptEntity.instrumentDetailsEntity?.ifscCode ?? ""));
      transactionBuffer.write(formatString(kTotalRcptAmt, receiptEntity.txtTotal?? "0"));

    }

    transactionBuffer.write('------------------------------------------------------\n');


    transactionBuffer.write(formatString(kInstallment, receiptEntity.txtInstallment?? "0"));
    transactionBuffer.write(formatString(kTxtTotal, receiptEntity.txtTotal ?? "0"));
    transactionBuffer.write(
        formatString(kPymtType, receiptEntity.pymtType ?? ""));
    transactionBuffer.write('------------------------------------------------------');
    bottomBuffer = StringBuffer();
    bottomBuffer.write(formatString(kCustName,receiptEntity.custName ?? ""));
    bottomBuffer.write(formatString(kMobile,receiptEntity.custMobile ?? ""));
    bottomBuffer.write(formatString(kCustAddr, receiptEntity.custAddress ?? ""));
    bottomBuffer.write(formatString(kEmpName, receiptEntity.empName ?? ""));
    bottomBuffer.write(formatString(kCustState, receiptEntity.state ?? ""));
    bottomBuffer.write(formatString(kOutStand, receiptEntity.outstanding ?? "" ));
    bottomBuffer.write(formatString(kAsOnDate, receiptEntity.asOnDate ?? ""));
    bottomBuffer.write(formatString(kReceptNo, "---------------------"));
    bottomBuffer.write(formatString(kRcptAmt, "---------------------"));
    bottomBuffer.write(formatString(kContNo, "---------------------"));
    bottomBuffer.write("  ");

    trans_details = transactionBuffer.toString();
    bottom_details = bottomBuffer.toString();
  }

  Future<void> onPrintReceipt(BuildContext context) async {

    PaymentReceiptEntity receiptEntity = await context
        .read<AccountDetailsBloc>()
        .onPrintReceipt(widget.paymentHistoryEntity,widget.itemEntity);

    fetchDetails(receiptEntity);

try {

  _flutterBluetoothVt97PrinterPlugin.printData("    ", Constants.kFontBold, Constants.kFontSize1, Constants.kFontAlignCenter);
  _flutterBluetoothVt97PrinterPlugin.printData("    ", Constants.kFontBold, Constants.kFontSize1, Constants.kFontAlignCenter);
  _flutterBluetoothVt97PrinterPlugin.printData(kMahindraFINANCE, Constants.kFontBold, Constants.kFontSize1, Constants.kFontAlignCenter);
  _flutterBluetoothVt97PrinterPlugin.printData(" ", Constants.kFontBold, Constants.kFontSize1, Constants.kFontAlignCenter);
  _flutterBluetoothVt97PrinterPlugin.printData(
      " DUPLICATE - ACCOUNT", Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);
  _flutterBluetoothVt97PrinterPlugin.printData(
      "$kMahindraFINANCE : (27366843287473847) ", Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);
  _flutterBluetoothVt97PrinterPlugin.printData(kSubHead, Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);

  _flutterBluetoothVt97PrinterPlugin.printData(
      formatString(kBRANCH,widget.paymentHistoryEntity?.branch ?? ""), Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);

  _flutterBluetoothVt97PrinterPlugin.printData("RECEIPT (Regular)", Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);
  _flutterBluetoothVt97PrinterPlugin.printData(
      '------------------------------------------------------', Constants.kFontBold, Constants.kFontSize1, Constants.kFontAlignLeft);
  _flutterBluetoothVt97PrinterPlugin.printData(details, Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);
  _flutterBluetoothVt97PrinterPlugin.printData(
      '------------------------------------------------------', Constants.kFontBold, Constants.kFontSize1, Constants.kFontAlignLeft);
  _flutterBluetoothVt97PrinterPlugin.printData(kTransactionDetails, Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignCenter);
  _flutterBluetoothVt97PrinterPlugin.printData(
      '------------------------------------------------------', Constants.kFontBold, Constants.kFontSize1, Constants.kFontAlignLeft);
  _flutterBluetoothVt97PrinterPlugin.printData(trans_details, Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);
  _flutterBluetoothVt97PrinterPlugin.printData(bottom_details, Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);

  _flutterBluetoothVt97PrinterPlugin.printData(kCustExecutiveSign, Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignCenter);
  _flutterBluetoothVt97PrinterPlugin.printData(formatString(kPlaceOfBusiness, widget.paymentHistoryEntity.principalPlaceForBusiness ?? ""), Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);
  _flutterBluetoothVt97PrinterPlugin.printData(receiptEntity.branchAddr ?? "", Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);

  _flutterBluetoothVt97PrinterPlugin.printData(formatString(kGSTINNo,receiptEntity.gstinNo ?? ""), Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);
  _flutterBluetoothVt97PrinterPlugin.printData( kDeclaration, Constants.kFontNormal, Constants.kFontSize1, Constants.kFontAlignLeft);
  _flutterBluetoothVt97PrinterPlugin.printData("    ", Constants.kFontBold, Constants.kFontSize1, Constants.kFontAlignCenter);
  _flutterBluetoothVt97PrinterPlugin.printQRCode(
      "https://do_qr_uat.mahindrafs.com:8081/UI/ValidateQR.aspx?Flag=RT&QRCode=<key>");
}catch(e){
  debugPrint(e.toString());
}
  }

  void onResendReceipt(BuildContext context) {
    context
        .read<AccountDetailsBloc>()
        .add(ResendReceiptEvent(paymentHistoryItemEntity: widget.itemEntity));
  }
}
