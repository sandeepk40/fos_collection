import "package:flutter/cupertino.dart";
import "package:fos_mobile_plugin/flutter_bluetooth_vt97_printer_plugin.dart";

import "../constants/app_constants.dart";
import "../constants/app_strings.dart";
import "../../features/accounts/account_details/domain/entities/payment_history_entity.dart";

class PrinterUtils{
  PrinterUtils();

  static String details = "", trans_details = "",bottom_details = "";

  static late StringBuffer receiptBuffer, transactionBuffer, bottomBuffer;

  static String formatString(String key, String value) {
    return '${key.padRight(30 - key.length, ' ')}: ${value}\n';
  }

  static Future<void> PrintReceipt(FlutterBluetoothVt97PrinterPlugin _flutterBluetoothVt97PrinterPlugin,
      PaymentHistoryEntity paymentHistoryEntity,
      PaymentHistoryItemEntity paymentHistoryItemEntity,
      PaymentReceiptEntity receiptEntity) async {
    fetchDetails(receiptEntity);
    try {

      _flutterBluetoothVt97PrinterPlugin.printVisiontekData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(kMahindraFINANCE, kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(" ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kDuplicateAccount, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "$kMahindraFINANCE : (27366843287473847) ", kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(kSubHead, kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          formatString(kBRANCH,paymentHistoryEntity?.branch ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(kReceiptRegular, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(details, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(kTransactionDetails, kFontNormal, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(trans_details, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(bottom_details, kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(kCustExecutiveSign, kFontNormal, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(formatString(kPlaceOfBusiness, paymentHistoryEntity.principalPlaceForBusiness ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(receiptEntity.branchAddr ?? "", kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(formatString(kGSTINNo,receiptEntity.gstinNo ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData( kDeclaration, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekQRCode(kQrCodeUrl);


      ///second print
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(kMahindraFINANCE, kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(" ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kDuplicateAccount, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "$kMahindraFINANCE : (27366843287473847) ", kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(kSubHead, kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          formatString(kBRANCH,paymentHistoryEntity?.branch ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(kReceiptRegular, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(details, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(kTransactionDetails, kFontNormal, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(trans_details, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(bottom_details, kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(kCustExecutiveSign, kFontNormal, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(formatString(kPlaceOfBusiness, paymentHistoryEntity.principalPlaceForBusiness ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(receiptEntity.branchAddr ?? "", kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin.printVisiontekData(formatString(kGSTINNo,receiptEntity.gstinNo ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData( kDeclaration, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin.printVisiontekQRCode(kQrCodeUrl);

    }catch(e){
      debugPrint(e.toString());
    }
  }

  static Future<void> PrintEvoluteReceipt(FlutterBluetoothVt97PrinterPlugin _flutterBluetoothVt97PrinterPlugin,
      PaymentHistoryEntity paymentHistoryEntity,
      PaymentHistoryItemEntity paymentHistoryItemEntity,
      PaymentReceiptEntity receiptEntity) async {
    fetchDetails(receiptEntity);
    try {

      _flutterBluetoothVt97PrinterPlugin..printEvoluteData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(kMahindraFINANCE, kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(" ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          kDuplicateAccount, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          "$kMahindraFINANCE : (27366843287473847) ", kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(kSubHead, kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          formatString(kBRANCH,paymentHistoryEntity?.branch ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(kReceiptRegular, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(details, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(kTransactionDetails, kFontNormal, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(trans_details, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(bottom_details, kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(kCustExecutiveSign, kFontNormal, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(formatString(kPlaceOfBusiness, paymentHistoryEntity.principalPlaceForBusiness ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(receiptEntity.branchAddr ?? "", kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(formatString(kGSTINNo,receiptEntity.gstinNo ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData( kDeclaration, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      // _flutterBluetoothVt97PrinterPlugin.printVisiontekQRCode(kQrCodeUrl);


      ///second print
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(kMahindraFINANCE, kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(" ", kFontBold, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          kDuplicateAccount, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          "$kMahindraFINANCE : (27366843287473847) ", kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(kSubHead, kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          formatString(kBRANCH,paymentHistoryEntity?.branch ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(kReceiptRegular, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(details, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(kTransactionDetails, kFontNormal, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(
          '------------------------------------------------------', kFontBold, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(trans_details, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(bottom_details, kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(kCustExecutiveSign, kFontNormal, kFontSize1, kFontAlignCenter);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(formatString(kPlaceOfBusiness, paymentHistoryEntity.principalPlaceForBusiness ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(receiptEntity.branchAddr ?? "", kFontNormal, kFontSize1, kFontAlignLeft);

      _flutterBluetoothVt97PrinterPlugin..printEvoluteData(formatString(kGSTINNo,receiptEntity.gstinNo ?? ""), kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData( kDeclaration, kFontNormal, kFontSize1, kFontAlignLeft);
      _flutterBluetoothVt97PrinterPlugin..printEvoluteData("    ", kFontBold, kFontSize1, kFontAlignCenter);
      // _flutterBluetoothVt97PrinterPlugin.printVisiontekQRCode(kQrCodeUrl);

    }catch(e){
      debugPrint(e.toString());
    }
  }

  static void fetchDetails(PaymentReceiptEntity receiptEntity) {
    receiptBuffer = StringBuffer();
    receiptBuffer.write(formatString(kState, receiptEntity.state ?? ""));
    receiptBuffer.write(formatString( kContractNo, receiptEntity.contractNo ?? ""));
    receiptBuffer.write(formatString(kDate, receiptEntity.dateTime ?? ""));
    receiptBuffer.write(formatString(kReceptNo, receiptEntity.receiptNo ?? ""));
    receiptBuffer.write(formatString(kRcptAmt, receiptEntity.receiptAmt ?? "0"));
    receiptBuffer.write('\n');
    // receiptBuffer.write("FOURTEEN THOUSAND EIGHT HUNDRED AND FIFTY ONE RUPEES ONLY");
    details = receiptBuffer.toString();
    transactionBuffer = StringBuffer();
    if(receiptEntity.pymtType?.contains(kCash.toUpperCase())==true){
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
}