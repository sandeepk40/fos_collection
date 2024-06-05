import "dart:async";
import "dart:convert";
import "dart:io";
import "dart:typed_data";
import "package:flutter/material.dart";
import "package:geolocator/geolocator.dart";
import "package:network/utils/connectivity_info.dart";
import "../../features/accounts/account_details/domain/entities/loan_details_entity.dart";
import "../../features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../features/common/master_config.dart";
import "../../features/payment/domain/entities/transaction_type_entity.dart";
import "../extensions/list_extensions.dart";
import "date_time_helper.dart";
import "package:storage/storage_manager.dart";
import "../../features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "../constants/app_constants.dart";
import "../constants/app_strings.dart";
import "package:image_picker/image_picker.dart";
import "../collection_enums.dart";
import "package:intl/intl.dart";

class CommonUtils {
  static ViewPayInSlipType getViewPayInSlipType(String type) {
    switch (type) {
      case kAll:
        return ViewPayInSlipType.all;
      case kCreated:
        return ViewPayInSlipType.created;
      // case kRejected:
      //   return ViewPayInSlipType.rejected;
      case kPending:
        return ViewPayInSlipType.pending;
      case kCompleted:
        return ViewPayInSlipType.completed;
      default:
        return ViewPayInSlipType.all;
    }
  }

  static Future<String> getLastSyncDate(Storage localStorage) async {
    DateTime? lastSyncDate =
        await localStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate);
    if (lastSyncDate != null) {
      String period = lastSyncDate.hour < 12 ? "AM" : "PM";
      int hourIn12HourFormat = 0;
      if (lastSyncDate.hour > 0) {
        hourIn12HourFormat = lastSyncDate.hour > 12
            ? lastSyncDate.hour - 12
            : lastSyncDate.hour == 0
                ? 12
                : lastSyncDate.hour;
      }
      String formattedHour = hourIn12HourFormat.toString().padLeft(2, "0");
      String formattedMinute = lastSyncDate.minute.toString().padLeft(2, "0");
      return "${DateFormat(DateTimeHelper.dateFormat_ddMMMyyyy).format(lastSyncDate)} | $formattedHour:$formattedMinute $period";
    } else {
      return "";
    }
  }

  static List<String> convertImagesToBase64(List<XFile?>? listXFiles) {
    List<String> listImages = [];
    if (listXFiles != null && listXFiles.isNotEmpty) {
      for (var xfile in listXFiles) {
        listImages.add(getImageToBase64(xfile));
      }
    }
    return listImages;
  }

  static String getImageToBase64(XFile? xfile) {
    if (xfile != null) {
      try {
        List<int> imageBytes = File(xfile.path).readAsBytesSync();
        return base64Encode(imageBytes);
      } catch (e) {
        return "";
      }
    }
    return "";
  }

  static String formatAmountWithCommas(double amount) {
    return (NumberFormat.currency(locale: "en_IN", symbol: "₹").format(amount))
        .replaceAll(".00", "");
  }

  static String getFileExtension(String fileName) {
    return "${fileName.split('.').last}";
  }

  static void showSnackBar(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Padding(
          padding: const EdgeInsets.all(2.0),
          child: Text(
            message,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }

  static List<String> getDenominationList() {
    return MasterConfig.paymentDropdown.denominationsList;
  }

  static List<int> getDenominationIntList() {
    return MasterConfig.paymentDropdown.denominationsList
        .map((String str) => int.parse(str))
        .toList();
  }

  static List<TransactionTypeData> getAutoFinTransactionList() {
    return MasterConfig.paymentDropdown.autoFinTransactionList
        .map((e) => TransactionTypeData(
            name: e.value.trim(),
            code: 0,
            children: e.children
                ?.map((e) => TransactionTypeData(
                    name: e.value.trim(), code: 0, children: [], value: 0))
                .toList(),
            value: 0))
        .toList();
  }

  static List<TransactionTypeData> getFinOneTransactionList() {
    return MasterConfig.paymentDropdown.finOneTransactionList
        .map((e) => TransactionTypeData(
            name: e.value.trim(),
            code: 0,
            children: e.children
                ?.map((e) => TransactionTypeData(
                    name: e.value.trim(), code: 0, children: [], value: 0))
                .toList(),
            value: 0))
        .toList();
  }

  static Future<bool> getNetworkStatus() async {
    return NetworkConnectivityInfo().isConnected();
  }

  static double convertAmount(String amount) {
    double value = amount.contains(kRupees)
        ? double.parse(convertIntoValidDouble(amount))
        : double.parse(amount);

    return value;
  }

  static String convertIntoValidDouble(String value) {
    return value
        .replaceAll(",", "")
        .replaceAll(kRupees, "")
        .replaceAll(" ", "");
  }

  static double getDropDownWidth(BuildContext context) {
    return MediaQuery.of(context).size.width - 80;
  }

  static int getTransactionCode(
      {required String type, required String accountType}) {
    Map<String, int> autoFinDataMap =
        MasterConfig.dataConfig.autoFinTransactionsCodes;
    Map<String, int> finOneDataMap =
        MasterConfig.dataConfig.finOneTransactionsCodes;
    return accountType == kAutofin
        ? autoFinDataMap[type.toUpperCase()] ?? -1
        : finOneDataMap[type.toUpperCase()] ?? -1;
  }

  static double computeTotalOverDueAmount(RecordPtpEntity? recordPtpEntity) {
    try {
      return convertAmount(
              recordPtpEntity?.allocatedAccountEntity?.amount ?? "0") +
          (recordPtpEntity?.allocatedAccountEntity?.aic ?? 0) +
          (recordPtpEntity?.allocatedAccountEntity?.currentDemand ?? 0) +
          (recordPtpEntity?.allocatedAccountEntity?.legalCharges ?? 0) +
          (recordPtpEntity?.allocatedAccountEntity?.chequeReturnCharges ?? 0) +
          (recordPtpEntity?.allocatedAccountEntity?.vehicleReleaseCharges ??
              0) +
          (recordPtpEntity?.allocatedAccountEntity?.cashHandlingCharges ?? 0);
    } catch (error) {
      return 0;
    }
  }

  static double computeTotalOverDueAmountInLoan(
      LoanDetailsEntity? loanDetailsEntity) {
    try {
      return (loanDetailsEntity?.overdueDemand ?? 0) +
          (loanDetailsEntity?.currentDemand ?? 0) +
          (loanDetailsEntity?.aic ?? 0) +
          (loanDetailsEntity?.legalCharges ?? 0) +
          (loanDetailsEntity?.chequeReturnCharges ?? 0) +
          (loanDetailsEntity?.vehicleReleaseCharges ?? 0);
    } catch (error) {
      return 0;
    }
  }

  static Uint8List convertBase64ToImage(String base64String) {
    return Base64Decoder().convert(base64String.split(",").last);
  }

  static Future<Position?> getCurrentPosition() async {
    final hasPermission = await handleLocationPermission();
    if (!hasPermission) return null;
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    return position;
  }

  static Future<bool> handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return false;
    }
    return true;
  }

  static String appendLeadingSpace(String? text) {
    if (text != null && text.isNotEmpty) {
      return " $text";
    }
    return "";
  }

  static String getNumberToIndianWords(int value) {
    int number = value;
    final List<String> units = [
      "",
      "one",
      "two",
      "three",
      "four",
      "five",
      "six",
      "seven",
      "eight",
      "nine"
    ];
    final List<String> teens = [
      "ten",
      "eleven",
      "twelve",
      "thirteen",
      "fourteen",
      "fifteen",
      "sixteen",
      "seventeen",
      "eighteen",
      "nineteen"
    ];
    final List<String> tens = [
      "",
      "",
      "twenty",
      "thirty",
      "forty",
      "fifty",
      "sixty",
      "seventy",
      "eighty",
      "ninety"
    ];
    if (number == 0) return "zero";
    String result = "";
    // Handle numbers in crores
    if ((number / 10000000).floor() > 0) {
      result += "${getNumberToIndianWords((number / 10000000).floor())} crore ";
      number %= 10000000;
    }
    // Handle numbers in lakhs
    if ((number / 100000).floor() > 0) {
      result += "${getNumberToIndianWords((number / 100000).floor())} lakh ";
      number %= 100000;
    }
    // Handle numbers in thousands
    if ((number / 1000).floor() > 0) {
      result += "${getNumberToIndianWords((number / 1000).floor())} thousand ";
      number %= 1000;
    }
    // Handle numbers in hundreds
    if ((number / 100).floor() > 0) {
      result += "${getNumberToIndianWords((number / 100).floor())} hundred ";
      number %= 100;
    }
    // Handle numbers less than 100
    if (number > 0) {
      if (result.isNotEmpty) result += "and ";
      if (number < 10) {
        result += units[number];
      } else if (number < 20) {
        result += teens[number - 10];
      } else {
        result += tens[(number / 10).floor()];
        if ((number % 10) > 0) result += " ${units[number % 10]}";
      }
    }
    return result.trim();
  }

  static double getAmount(
      {required String transactionType,
      required RecordPtpEntity recordPtpEntity}) {
    switch (transactionType) {
      case kInstallmentAmount:
        double totalInstallmentAmount =
            (recordPtpEntity.allocatedAccountEntity?.currentDemand ?? 0) +
                (CommonUtils.convertAmount(
                    recordPtpEntity.allocatedAccountEntity?.amount ?? "0"));
        return getAbsoluteAmount(totalInstallmentAmount);
      case kAIC:
        return getAbsoluteAmount(
            recordPtpEntity.allocatedAccountEntity?.aic ?? 0);
      case kLegalCharges:
        return getAbsoluteAmount(
            recordPtpEntity.allocatedAccountEntity?.legalCharges ?? 0);
      case kChequeReturnCharges:
        return getAbsoluteAmount(
            recordPtpEntity.allocatedAccountEntity?.chequeReturnCharges ?? 0);
      case kVehicleReleaseCharges:
        return getAbsoluteAmount(
            recordPtpEntity.allocatedAccountEntity?.vehicleReleaseCharges ?? 0);
      case kTotalOverdueAmount:
        double totalOverDue =
            CommonUtils.computeTotalOverDueAmount(recordPtpEntity);
        return getAbsoluteAmount(totalOverDue);
      default:
        return 0;
    }
  }

  static double getAbsoluteAmount(double amount) {
    return amount > 0 ? amount : 0;
  }
}
