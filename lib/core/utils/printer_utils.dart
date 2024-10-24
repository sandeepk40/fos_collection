import "package:config/config.dart";
import "package:flutter/cupertino.dart";
import "package:fos_mobile_plugin/flutter_bluetooth_vt97_printer_plugin.dart";
import "package:intl/intl.dart";

import "../../features/accounts/account_details/domain/entities/payment_history_entity.dart";
import "../constants/app_constants.dart";
import "../constants/app_strings.dart";
import "common_utils.dart";

class PrinterUtils {
  PrinterUtils();
  static String kQrCodeUrl =
      Config.manager.getStringConfig(key: ConfigKeys.collectionQRCodeUrl);
  static String details = "", trans_details = "", bottom_details = "";
  static String DASH_LINE =
      "------------------------------------------------------";
  static late StringBuffer receiptBuffer, transactionBuffer, bottomBuffer;
  static String qrCodeQueryStr = "";
  static String formatString(String key, String value, int printerType) {
    return printerType == 1
        ? "${key.padRight(key.length + 40 - (2 * key.length))} : $value\n"
        : "${key.padRight(19)}: $value\n";
  }

  static Future<void> printVisionTekReceipt(
      FlutterBluetoothVt97PrinterPlugin flutterBluetoothVt97PrinterPlugin,
      PaymentHistoryEntity paymentHistoryEntity,
      PaymentHistoryItemEntity paymentHistoryItemEntity,
      PaymentReceiptEntity receiptEntity) async {
    fetchDetails(receiptEntity, paymentHistoryItemEntity, 1);
    try {
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "  \n  ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekImage("");
      // flutterBluetoothVt97PrinterPlugin.printVisiontekData(
      //     "    ", kFontBold, kFontSize1, kFontAlignCenter);
      // flutterBluetoothVt97PrinterPlugin.printVisiontekData(
      //     "    ", kFontBold, kFontSize1, kFontAlignCenter);
      // flutterBluetoothVt97PrinterPlugin.printVisiontekData(
      //     kMahindraFINANCE, kFontBold, kFontSize1, kFontAlignCenter);
      // flutterBluetoothVt97PrinterPlugin.printVisiontekData(
      //     " ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "$kMahindraFINANCE : $kMahindraNumber ",
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          paymentHistoryEntity.mahindraFinanceBranchAddress ?? "",
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          formatString(kBRANCH, paymentHistoryEntity.branch ?? "", 1),
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kReceiptRegular, kFontNormal, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          DASH_LINE, kFontBold, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          details, kFontNormal, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          DASH_LINE, kFontBold, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kTransactionDetails, kFontNormal, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          DASH_LINE, kFontBold, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          trans_details, kFontNormal, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          bottom_details, kFontNormal, kFontSize1, kFontAlignLeft);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kCustExecutiveSign, kFontNormal, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          formatString(kPlaceOfBusiness,
              paymentHistoryEntity.principalPlaceForBusiness ?? "", 1),
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          receiptEntity.branchAddr ?? "",
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          formatString(kGSTINNo, receiptEntity.gstinNo ?? "", 1),
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kDeclaration, kFontNormal, kFontSize1, kFontAlignLeft);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          receiptEntity.receiptNo ?? "",
          kFontBold,
          kFontSize1,
          kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin
          .printVisiontekQRCode(kQrCodeUrl + qrCodeQueryStr);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kMahindraFinanceWebsiteInformation,
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);

      ///second print
      // flutterBluetoothVt97PrinterPlugin.printVisiontekData(
      //     "  \n  ", kFontBold, kFontSize1, kFontAlignCenter);
      // flutterBluetoothVt97PrinterPlugin.printVisiontekImage("");
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kMahindraFINANCE, kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          " ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kDuplicateAccount, kFontNormal, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "$kMahindraFINANCE : $kMahindraNumber ",
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          paymentHistoryEntity.mahindraFinanceBranchAddress ?? "",
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          formatString(kBRANCH, paymentHistoryEntity.branch ?? "", 1),
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kReceiptRegular, kFontNormal, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          DASH_LINE, kFontBold, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          details, kFontNormal, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          DASH_LINE, kFontBold, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kTransactionDetails, kFontNormal, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          DASH_LINE, kFontBold, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          trans_details, kFontNormal, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          bottom_details, kFontNormal, kFontSize1, kFontAlignLeft);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kCustExecutiveSign, kFontNormal, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          formatString(kPlaceOfBusiness,
              paymentHistoryEntity.principalPlaceForBusiness ?? "", 1),
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          receiptEntity.branchAddr ?? "",
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          formatString(kGSTINNo, receiptEntity.gstinNo ?? "", 1),
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kDeclaration, kFontNormal, kFontSize1, kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          receiptEntity.receiptNo ?? "",
          kFontBold,
          kFontSize1,
          kFontAlignCenter);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin
          .printVisiontekQRCode(kQrCodeUrl + qrCodeQueryStr);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);

      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          kMahindraFinanceWebsiteInformation,
          kFontNormal,
          kFontSize1,
          kFontAlignLeft);
      flutterBluetoothVt97PrinterPlugin.printVisiontekData(
          "    ", kFontBold, kFontSize1, kFontAlignCenter);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  static Future<void> printEvoluteReceipt(
      FlutterBluetoothVt97PrinterPlugin flutterBluetoothVt97PrinterPlugin,
      PaymentHistoryEntity paymentHistoryEntity,
      PaymentHistoryItemEntity paymentHistoryItemEntity,
      PaymentReceiptEntity receiptEntity) async {
    fetchDetails(receiptEntity, paymentHistoryItemEntity, 2);
    try {
      String title = "    \n";
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(title, kFontSize2);
      flutterBluetoothVt97PrinterPlugin.printEvoluteImage("strUrl");
      flutterBluetoothVt97PrinterPlugin.printEvoluteData("\n", kFontSize2);
      // String title = "    \n     \n    $kMahindraFINANCE \n";
      // flutterBluetoothVt97PrinterPlugin.printEvoluteData(title, kFontSize2);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          "$kMahindraFINANCE : $kMahindraNumber ", kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          paymentHistoryEntity.mahindraFinanceBranchAddress ?? "", kFontSize1);

      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          formatString(kBRANCH, paymentHistoryEntity.branch ?? "", 2),
          kFontSize1);

      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          kReceiptRegular, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(DASH_LINE, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(details, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(DASH_LINE, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          kTransactionDetails, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(DASH_LINE, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          trans_details, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          bottom_details, kFontSize1);

      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          kCustExecutiveSign, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          formatString(kPlaceOfBusiness,
              paymentHistoryEntity.principalPlaceForBusiness ?? "", 2),
          kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          receiptEntity.branchAddr ?? "", kFontSize1);

      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          formatString(kGSTINNo, receiptEntity.gstinNo ?? "", 2), kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          kDeclaration, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData("    ", kFontSize2);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
        receiptEntity.receiptNo ?? "",
        kFontSize2,
      );
      flutterBluetoothVt97PrinterPlugin.printEvoluteData("    ", kFontSize2);

      flutterBluetoothVt97PrinterPlugin
          .printEvoluteQRCode(kQrCodeUrl + qrCodeQueryStr);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData("    ", kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData("    ", kFontSize1);

      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          kMahindraFinanceWebsiteInformation, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData("    ", kFontSize1);

      ///second print
      // flutterBluetoothVt97PrinterPlugin.printEvoluteData(title, kFontSize2);
      // flutterBluetoothVt97PrinterPlugin.printEvoluteImage("strUrl");
      // flutterBluetoothVt97PrinterPlugin.printEvoluteData("\n", kFontSize2);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(title, kFontSize2);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          kDuplicateAccount, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          "$kMahindraFINANCE : $kMahindraNumber ", kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          paymentHistoryEntity.mahindraFinanceBranchAddress ?? "", kFontSize1);

      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          formatString(kBRANCH, paymentHistoryEntity.branch ?? "", 2),
          kFontSize1);

      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          kReceiptRegular, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(DASH_LINE, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(details, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(DASH_LINE, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          kTransactionDetails, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(DASH_LINE, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          trans_details, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          bottom_details, kFontSize1);

      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          kCustExecutiveSign, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          formatString(kPlaceOfBusiness,
              paymentHistoryEntity.principalPlaceForBusiness ?? "", 2),
          kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          receiptEntity.branchAddr ?? "", kFontSize1);

      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          formatString(kGSTINNo, receiptEntity.gstinNo ?? "", 2), kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          kDeclaration, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData("    ", kFontSize2);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
        receiptEntity.receiptNo ?? "",
        kFontSize2,
      );
      flutterBluetoothVt97PrinterPlugin.printEvoluteData("    ", kFontSize2);
      flutterBluetoothVt97PrinterPlugin
          .printEvoluteQRCode(kQrCodeUrl + qrCodeQueryStr);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData("    ", kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData("    ", kFontSize1);

      flutterBluetoothVt97PrinterPlugin.printEvoluteData(
          kMahindraFinanceWebsiteInformation, kFontSize1);
      flutterBluetoothVt97PrinterPlugin.printEvoluteData("    ", kFontSize1);
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  static void fetchDetails(
    PaymentReceiptEntity receiptEntity,
    PaymentHistoryItemEntity itemEntity,
    int printerType,
  ) {
    // qrCodeQueryStr  = "{\"RefType\":\"RT\",\"RefNo\":\"${receiptEntity.receiptNo}\",\"HeaderKey\":\"B+<HeaderKey>\"}";
    qrCodeQueryStr = receiptEntity.qrCodeData ?? "";
    receiptBuffer = StringBuffer();
    receiptBuffer
        .write(formatString(kState, receiptEntity.state ?? "", printerType));
    if (receiptEntity.hdrKey != null || receiptEntity.hdrKey != "") {
      receiptBuffer
          .write(formatString(kHDR, receiptEntity.hdrKey ?? "", printerType));
    }
    receiptBuffer.write(
        formatString(kContractNo, receiptEntity.contractNo ?? "", printerType));
    receiptBuffer.write(formatString(
        kDate,
        DateFormat(DateFormater.ddMMyyyyHHmmss)
            .format(DateTime.parse(receiptEntity.dateTime ?? "")),
        printerType));
    receiptBuffer.write(
        formatString(kReceptNo, receiptEntity.receiptNo ?? "", printerType));
    receiptBuffer.write(
        formatString(kRcptAmt, receiptEntity.receiptAmt ?? "0", printerType));
    receiptBuffer.write("\n");
    receiptBuffer.write(
        "${CommonUtils.getNumberToIndianWords(double.parse((receiptEntity.receiptAmt ?? "0")).toInt()).toUpperCase()} ONLY");
    details = receiptBuffer.toString();
    transactionBuffer = StringBuffer();
    if (receiptEntity.pymtType?.contains(kCash.toUpperCase()) == true) {
      receiptEntity.denominationList?.forEach((element) {
        transactionBuffer.write(
            "${element.value} X ${element.quantity}  = ${element.total} \n");
      });
      transactionBuffer.write(formatString(
          kDenoTotal,
          (receiptEntity.denominationList
              ?.fold<double>(0, (sum, item) => sum + item.total)).toString(),
          printerType));
      transactionBuffer.write(formatString(
          kTotalRcptAmt,
          (receiptEntity.denominationList
              ?.fold<double>(0, (sum, item) => sum + item.total)).toString(),
          printerType));
    } else {
      transactionBuffer.write(formatString(
          kInstNo,
          receiptEntity.instrumentDetailsEntity?.instumentNo ?? "",
          printerType));
      transactionBuffer.write(formatString(
          kInstDate,
          receiptEntity.instrumentDetailsEntity?.instumentDate ?? "",
          printerType));
      transactionBuffer.write(formatString(kIfscCode,
          receiptEntity.instrumentDetailsEntity?.ifscCode ?? "", printerType));
      transactionBuffer.write(formatString(
          kTotalRcptAmt, receiptEntity.txtTotal ?? "0", printerType));
    }
    transactionBuffer.write("--------------------------------------------\n");

    itemEntity.transactionDetails?.forEach((element) {
      transactionBuffer.write(formatString(
          "${CommonUtils.getTransactionCode(accountType: receiptEntity.accountType ?? "", type: element.name)}  ${element.name}",
          element.value.toString(),
          printerType));
    });
    if (double.parse(receiptEntity.refundAmount ?? "0.0") != 0) {
      transactionBuffer.write(formatString(
          kRefundAmt, receiptEntity.refundAmount ?? "0", printerType));
    }

    transactionBuffer.write(
        formatString(kTxtTotal, receiptEntity.txtTotal ?? "0", printerType));
    transactionBuffer.write(
        formatString(kPymtType, receiptEntity.pymtType ?? "", printerType));
    transactionBuffer.write("-------------------------------------------");
    bottomBuffer = StringBuffer();
    bottomBuffer.write(
        formatString(kCustName, receiptEntity.custName ?? "", printerType));
    bottomBuffer.write(
        formatString(kMobile, receiptEntity.custMobile ?? "", printerType));
    bottomBuffer.write(
        formatString(kCustAddr, receiptEntity.custAddress ?? "", printerType));
    bottomBuffer.write(
        formatString(kEmpName, receiptEntity.empName ?? "", printerType));
    bottomBuffer.write(
        formatString(kCustState, receiptEntity.state ?? "", printerType));
    bottomBuffer.write(
        formatString(kOutStand, receiptEntity.outstanding ?? "", printerType));
    bottomBuffer.write(
        formatString(kAsOnDate, receiptEntity.asOnDate ?? "", printerType));
    bottomBuffer.write("$kReceptNo      : -----------------------------\n");
    bottomBuffer.write("$kRcptAmt     : ----------------------------\n");
    bottomBuffer.write("$kContNo       : -----------------------------\n");
    bottomBuffer.write("  ");

    trans_details = transactionBuffer.toString();
    bottom_details = bottomBuffer.toString();
  }
}
