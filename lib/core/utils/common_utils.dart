import "dart:async";
import "dart:convert";
import "dart:io";
import "dart:typed_data";
import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:localization/localization.dart";
import "package:url_launcher/url_launcher.dart";
import "../../features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../features/widgets/custom_dialog_box_widget.dart";
import "../extensions/collection_localization_extension.dart";
import "user_session_info.dart";
import "package:geolocator/geolocator.dart";
import "package:network/utils/connectivity_info.dart";
import "../../features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "../../features/accounts/account_details/domain/entities/loan_details_entity.dart";
import "../../features/common/account/domain/entities/contact_address_entity.dart";
import "../../features/common/master_config.dart";
import "../../features/payment/domain/entities/transaction_type_entity.dart";
import "../entity/contact_number_entity.dart";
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
      case kRejected:
        return ViewPayInSlipType.rejected;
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
      return "${DateFormat(DateTimeHelper.dateFormatDdMmmYyyy).format(lastSyncDate)} | $formattedHour:$formattedMinute $period";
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

  static String formatValueWithTwoDigits(String value) {
    return value.toString().padLeft(2, "0");
  }

  static String formatAmountWithCommas(double amount) {
    return (NumberFormat.currency(locale: "en_IN", symbol: "₹").format(amount))
        .replaceAll(".00", "");
  }

  static String getFileExtension(String fileName) {
    return "${fileName.split('.').last}";
  }

  static List<String> getFieldsHistoryDetails(
      String modeofContact, String disposition, String subDisposition) {
    if (modeofContact.toLowerCase() == kVisit.toLowerCase()) {
      return getFieldsVisit(disposition, subDisposition);
    } else {
      return getFieldsCall(disposition, subDisposition);
    }
  }

  static List<String> getFieldsCall(String disposition, String subDisposition) {
    final List<String> uiControlsFields = [];
    uiControlsFields.add(kDisposition);
    if (disposition == kPromiseToPay ||
        disposition == kPromiseToPayBranch ||
        disposition == kFollowUp) {
      if (disposition == kPromiseToPay) {
        uiControlsFields.add(kAmount);
        uiControlsFields.add(kPtpDate);
        uiControlsFields.add(kTime);
        uiControlsFields.add(kChooseAddress);
      }
      if (disposition == kPromiseToPayBranch) {
        uiControlsFields.add(kAmount);
        uiControlsFields.add(kPtpDate);
      }
      if (disposition == kFollowUp) {
        uiControlsFields.add(kFollowUpDate);
        uiControlsFields.add(kConatctNumber);
      }
      uiControlsFields.add(kAddComments);
      uiControlsFields.add(kRequestSuperVisorVisit);
    } else {
      uiControlsFields.add(kSubDisposition);

      if (subDisposition == kCustomerExpired) {
        uiControlsFields.add(kRequestSuperVisorVisit);
        uiControlsFields.add(kDeathCertificateText);
      }
      uiControlsFields.add(kAddComments);
    }
    if (subDisposition == kCanNotPay ||
        subDisposition == kWillNotPay ||
        subDisposition == kCustomerNonContactble) {
      uiControlsFields.add(kRequestSuperVisorVisit);
    }
    return uiControlsFields;
  }

  static List<String> getFieldsVisit(
      String disposition, String subDisposition) {
    final List<String> uiControlsFields = [];
    uiControlsFields.add(kPersonContacted);
    uiControlsFields.add(kDisposition);
    if (disposition == kPromiseToPay ||
        disposition == kPromiseToPayBranch ||
        disposition == kFollowUp) {
      if (disposition == kPromiseToPay) {
        uiControlsFields.add(kAmount);
        uiControlsFields.add(kPtpDate);
        uiControlsFields.add(kTime);
        uiControlsFields.add(kChooseAddress);
      }
      if (disposition == kPromiseToPayBranch) {
        uiControlsFields.add(kAmount);
        uiControlsFields.add(kPtpDate);
      }
      if (disposition == kFollowUp) {
        uiControlsFields.add(kFollowUpDate);
        uiControlsFields.add(kChooseAddress);
      }
      uiControlsFields.add(kAddComments);
      uiControlsFields.add(kRequestSuperVisorVisit);
      uiControlsFields.add(kHaveYouSeenVehicle);
    } else {
      uiControlsFields.add(kSubDisposition);
      if (disposition == kCustomerNonContactble) {
        uiControlsFields.add(kChooseAddress);
      }
      uiControlsFields.add(kAddComments);

      if (subDisposition == kCanNotPay ||
          subDisposition == kWillNotPay ||
          subDisposition == kCustomerNonContactble) {
        uiControlsFields.add(kRequestSuperVisorVisit);
      }

      if (subDisposition.toLowerCase() ==
          "${kCustomerCriticallyIll.toLowerCase()}") {
        uiControlsFields.add(kCustomerCriticallyIll);
      }

      if (subDisposition.toLowerCase() ==
          "${kCustomerHasSubleasedTheVehicle.toLowerCase()}") {
        uiControlsFields.add(kCustomerHasSubleasedTheVehicle);
      }

      if (subDisposition.toLowerCase() == "${kVehicleAccident.toLowerCase()}" ||
          subDisposition.toLowerCase() ==
              "${kInsuranceClaimRejected.toLowerCase()}" ||
          subDisposition.toLowerCase() ==
              "${kInsuranceClaimPending.toLowerCase()}" ||
          subDisposition.toLowerCase() ==
              "${kCanNotPayVehicleTheftStolen.toLowerCase()}") {
        uiControlsFields.add(kVehicleInsurance);
      }

      if (subDisposition.toLowerCase() ==
          "${kInsuranceClaimPending.toLowerCase()}") {
        uiControlsFields.add(kInsuranceClaimImage);
      }

      if (subDisposition.toLowerCase() ==
          "${kVehicleSeizedByGovt.toLowerCase()}") {
        uiControlsFields.add(kVehicleSeizedByGovt);
      }

      if (subDisposition == kDoorLocked) {
        uiControlsFields.add(kProofOfVisitType);
        uiControlsFields.add(kImageProof);
      }

      if (subDisposition == kCustomerExpired) {
        uiControlsFields.add(kRequestSuperVisorVisit);
        uiControlsFields.add(kDeathCertificateText);
      }
      if (subDisposition == kInsuranceClaimPending) {
        uiControlsFields.add(kSeenInsuranceClaimForm);
      }
      if (disposition == kWillNotPay &&
          subDisposition.toLowerCase() ==
              "${kWillNotPayVehicleTheftStolen.toLowerCase()}") {
        uiControlsFields.add(kHaveYouSeenFIR);
      }

      if (disposition == kCanNotPay &&
          subDisposition.toLowerCase() ==
              "${kCanNotPayVehicleTheftStolen.toLowerCase()}") {
        uiControlsFields.add(kHaveYouSeenFIR);
      }

      if (subDisposition.toLowerCase() == "${kCustomerInJail.toLowerCase()}") {
        uiControlsFields.add(kFIRDocument);
      }
      if (subDisposition != kVehicleSeizedByGovt ||
          subDisposition != kCustomerNonContactble ||
          subDisposition != kCustomerShifted ||
          subDisposition.toLowerCase() !=
              "${kWillNotPayVehicleTheftStolen.toLowerCase()}") {
        uiControlsFields.add(kHaveYouSeenVehicle);
      }
    }
    return uiControlsFields;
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

  static List<TransactionTypeData> getAutoFinTransactionModeDropDownValue(
      {required String subDisposition}) {
    switch (subDisposition) {
      case kCash:
        return MasterConfig.paymentDropdown.autoFinCashTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kCheque:
        return MasterConfig.paymentDropdown.autoFinChequeTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kDD:
        return MasterConfig.paymentDropdown.autoFinDDTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kDynamicQR:
        return MasterConfig.paymentDropdown.autoFinDynamicQRTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      default:
        return [];
    }
  }

  static List<TransactionTypeData> getFinoneDueTransactionModeDropDownValue(
      {required String subDisposition}) {
    switch (subDisposition) {
      case kCash:
        return MasterConfig.paymentDropdown.finOneCashTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kCheque:
        return MasterConfig.paymentDropdown.finOneChequeTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kDD:
        return MasterConfig.paymentDropdown.finOneDDTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kDynamicQR:
        return MasterConfig.paymentDropdown.finOneDynamicQRTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      default:
        return [];
    }
  }

  static List<TransactionTypeData> getFinoneTransactionModeDropDownValue(
      {required String subDisposition}) {
    switch (subDisposition) {
      case kCash:
        return []
          ..addAll(MasterConfig.paymentDropdown.finOneCashTransactionList
              .map((e) => TransactionTypeData(
                  name: e.value.trim(),
                  code: 0,
                  children: e.children
                      ?.map((e) => TransactionTypeData(
                          name: e.value.trim(),
                          code: 0,
                          children: [],
                          value: 0))
                      .toList(),
                  value: 0))
              .toList())
          ..addAll(MasterConfig.paymentDropdown.finOneNonDueCashTransactionList
              .map((e) => TransactionTypeData(
                  name: e.value.trim(),
                  code: 0,
                  children: e.children
                      ?.map((e) => TransactionTypeData(
                          name: e.value.trim(),
                          code: 0,
                          children: [],
                          value: 0))
                      .toList(),
                  value: 0))
              .toList());

      case kCheque:
        return []
          ..addAll(MasterConfig.paymentDropdown.finOneChequeTransactionList
              .map((e) => TransactionTypeData(
                  name: e.value.trim(),
                  code: 0,
                  children: e.children
                      ?.map((e) => TransactionTypeData(
                          name: e.value.trim(),
                          code: 0,
                          children: [],
                          value: 0))
                      .toList(),
                  value: 0))
              .toList())
          ..addAll(MasterConfig
              .paymentDropdown.finOneNonDueChequeTransactionList
              .map((e) => TransactionTypeData(
                  name: e.value.trim(),
                  code: 0,
                  children: e.children
                      ?.map((e) => TransactionTypeData(
                          name: e.value.trim(),
                          code: 0,
                          children: [],
                          value: 0))
                      .toList(),
                  value: 0))
              .toList());
      case kDD:
        return []
          ..addAll(MasterConfig.paymentDropdown.finOneDDTransactionList
              .map((e) => TransactionTypeData(
                  name: e.value.trim(),
                  code: 0,
                  children: e.children
                      ?.map((e) => TransactionTypeData(
                          name: e.value.trim(),
                          code: 0,
                          children: [],
                          value: 0))
                      .toList(),
                  value: 0))
              .toList())
          ..addAll(MasterConfig.paymentDropdown.finOneNonDueDDTransactionList
              .map((e) => TransactionTypeData(
                  name: e.value.trim(),
                  code: 0,
                  children: e.children
                      ?.map((e) => TransactionTypeData(
                          name: e.value.trim(),
                          code: 0,
                          children: [],
                          value: 0))
                      .toList(),
                  value: 0))
              .toList());
      case kDynamicQR:
        return []
          ..addAll(MasterConfig.paymentDropdown.finOneDynamicQRTransactionList
              .map((e) => TransactionTypeData(
                  name: e.value.trim(),
                  code: 0,
                  children: e.children
                      ?.map((e) => TransactionTypeData(
                          name: e.value.trim(),
                          code: 0,
                          children: [],
                          value: 0))
                      .toList(),
                  value: 0))
              .toList())
          ..addAll(MasterConfig
              .paymentDropdown.finOneNonDueDynamicQRTransactionList
              .map((e) => TransactionTypeData(
                  name: e.value.trim(),
                  code: 0,
                  children: e.children
                      ?.map((e) => TransactionTypeData(
                          name: e.value.trim(),
                          code: 0,
                          children: [],
                          value: 0))
                      .toList(),
                  value: 0))
              .toList());
      default:
        return [];
    }
  }

  static List<TransactionTypeData> getFinoneNonDueTransactionModeDropDownValue(
      {required String subDisposition}) {
    switch (subDisposition) {
      case kCash:
        return MasterConfig.paymentDropdown.finOneNonDueCashTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kCheque:
        return MasterConfig.paymentDropdown.finOneNonDueChequeTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kDD:
        return MasterConfig.paymentDropdown.finOneNonDueDDTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kDynamicQR:
        return MasterConfig.paymentDropdown.finOneNonDueDynamicQRTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      default:
        return [];
    }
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

  static List<TransactionTypeData> getAutoFinTransactioBadDebtList(
      {required String transactionMode}) {
    switch (transactionMode) {
      case kCash:
        return MasterConfig.paymentDropdown.autoFinCashBadDebtTransactioList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kCheque:
        return MasterConfig.paymentDropdown.autoFinChequeBadDebtTransactioList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kDD:
        return MasterConfig.paymentDropdown.autoFinDDBadDebtTransactioList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kDynamicQR:
        return MasterConfig
            .paymentDropdown.autoFinDynamicQRBadDebtTransactioList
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
    return [];
  }

  static List<TransactionTypeData> getAutoFinTransactionListForDisposalLoss(
      {required String transactionMode}) {
    switch (transactionMode) {
      case kCash:
        return MasterConfig
            .paymentDropdown.autoFinCashDisposalLossTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kCheque:
        return MasterConfig
            .paymentDropdown.autoFinChequeDisposalLossTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kDD:
        return MasterConfig.paymentDropdown.autoFinDDDisposalLossTransactionList
            .map((e) => TransactionTypeData(
                name: e.value.trim(),
                code: 0,
                children: e.children
                    ?.map((e) => TransactionTypeData(
                        name: e.value.trim(), code: 0, children: [], value: 0))
                    .toList(),
                value: 0))
            .toList();
      case kDynamicQR:
        return MasterConfig
            .paymentDropdown.autoFinDynamicQRDisposalLossTransactionList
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
    return [];
  }

  static Future<bool> getNetworkStatus() async {
    return NetworkConnectivityInfo().isInternetAvailable();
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
      ///not working in lower android versions ie. 11, 12.
      // forceAndroidLocationManager: true,
      // timeLimit: Duration(seconds: 10),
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

  static Uint8List uint8ListFromBase64String(String base64String) {
    return base64Decode(base64String);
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

  static List<String> getNonDueTransactionType() {
    return [kAIC, kLegalCharges, kChequeReturnCharges, kVehicleReleaseCharges];
  }

  static double getAbsoluteAmount(double amount) {
    return amount > 0 ? amount : 0;
  }

  static String getAddressTypeNotAddedAccountDetails(
      List<ContactAddressEntity>? contactAddresses) {
    List<String> allAddressTypes = [
      kPermanentAddressType,
      kCorrespondenceAddress,
      kAlternateAddress1,
      kAlternateAddress2,
      kAlternateAddress3,
      kAlternateAddress4
    ];
    List<String> missingAddressType = [];
    if (contactAddresses != null) {
      List<String?> addedAddressTypes =
          contactAddresses.map((e) => e.type?.toLowerCase()).toList();
      for (var addressType in allAddressTypes) {
        if (!addedAddressTypes.contains(addressType.toLowerCase())) {
          missingAddressType.add(addressType);
        }
      }
    }
    return missingAddressType.isNotEmpty ? missingAddressType.first : "";
  }

  static String getContactTypeNotAdded(List<ContactNumberEntity>? contacts) {
    List<String> allContactTypes = [
      kPrimaryNumber,
      "$kAlternateContact 1",
      "$kAlternateContact 2",
      "$kAlternateContact 3",
      "$kAlternateContact 4",
      "$kAlternateContact 5",
    ];
    List<String> missingContact = [];
    if (contacts != null) {
      List<String?> addedAddressTypes =
          contacts.map((e) => e.type?.toLowerCase()).toList();
      for (var contactType in allContactTypes) {
        if (!addedAddressTypes.contains(contactType.toLowerCase())) {
          missingContact.add(contactType);
        }
      }
    }
    return missingContact.isNotEmpty ? missingContact.first : "";
  }

  static String getAddressTypeNotAdded(List<AddressEntity>? contactAddresses) {
    List<String> allAddressTypes = [
      kPermanentAddressType,
      kCorrespondenceAddress,
      kAlternateAddress1,
      kAlternateAddress2,
      kAlternateAddress3,
      kAlternateAddress4
    ];
    List<String> missingAddressType = [];
    if (contactAddresses != null) {
      List<String?> addedAddressTypes = contactAddresses
          .map((e) => e.primaryBorrowerAddressType?.toLowerCase())
          .toList();
      for (var addressType in allAddressTypes) {
        if (!addedAddressTypes.contains(addressType.toLowerCase())) {
          missingAddressType.add(addressType);
        }
      }
    }
    return missingAddressType.isNotEmpty ? missingAddressType.first : "";
  }

  static String getPrimaryContactNumberAccountDetails(
      List<ContactNumberEntity>? contactNumbers) {
    if (contactNumbers != null && contactNumbers.isNotEmpty) {
      ContactNumberEntity contactNumberEntity = contactNumbers.firstWhere(
          (element) =>
              (element.type ?? "").toLowerCase() ==
              kPrimaryNumber.toLowerCase(),
          orElse: () => ContactNumberEntity(
              phoneNumber: contactNumbers.first.phoneNumber));
      return contactNumberEntity.phoneNumber.toString();
    } else {
      return "";
    }
  }

  static String getPrimaryContactNumber(
      List<ContactNumberEntity> contactNumbers) {
    if (contactNumbers.isNotEmpty) {
      ContactNumberEntity contactNumberEntity = contactNumbers.firstWhere(
          (element) =>
              (element.type ?? "").toLowerCase() ==
              kPrimaryNumber.toLowerCase(),
          orElse: () => ContactNumberEntity(
              phoneNumber: contactNumbers.first.phoneNumber));
      return contactNumberEntity.phoneNumber.toString();
    } else {
      return "";
    }
  }

  static AddressEntity? getPrimaryAddressAccountDetails(
      List<ContactAddressEntity>? addressEntity) {
    if (addressEntity != null && addressEntity.isNotEmpty) {
      ContactAddressEntity contactAddressEntity = addressEntity.firstWhere(
          (element) =>
              (element.type ?? "").toLowerCase() ==
              kPermanentAddressType.toLowerCase(),
          orElse: () => addressEntity.first);
      return AddressEntity(
        primaryBorrowerAddressId: contactAddressEntity.addressIndex,
        primaryBorrowerAddressType: contactAddressEntity.type,
        addressLine1: contactAddressEntity.addressLine1,
        addressLine2: contactAddressEntity.addressLine2,
        addressLine3: contactAddressEntity.addressLine3,
        city: contactAddressEntity.city,
        state: contactAddressEntity.state,
        zipCode: contactAddressEntity.zipCode,
      );
    } else {
      return null;
    }
  }

  static AddressEntity? getPrimaryAddress(List<AddressEntity>? addressEntity) {
    if (addressEntity != null && addressEntity.isNotEmpty) {
      AddressEntity addressEntityPrimary = addressEntity.firstWhere(
          (element) =>
              (element.primaryBorrowerAddressType ?? "").toLowerCase() ==
              kPermanentAddressType.toLowerCase(),
          orElse: () => addressEntity.first);
      return addressEntityPrimary;
    } else {
      return null;
    }
  }

  static bool containsOnlyChars(String inputString) {
    // Regular expression pattern to match only characters (no numbers)
    RegExp pattern = RegExp(
        r"^[a-zA-Z\s]+$"); // This pattern allows only letters (upper and lower case) and spaces

    // Use RegExp.hasMatch() to check if the entire string matches the pattern
    return pattern.hasMatch(inputString);
  }

  static bool isAlphaNumeric(String inputString) {
    // Regular expression pattern to match only characters (no numbers)
    RegExp pattern = RegExp(
        kAlphaNumericRegXText); // This pattern allows only letters, numbers(upper and lower case) and spaces
    return pattern.hasMatch(inputString);
  }

  static String getInitials(String value) {
    return value.isNotEmpty
        ? value.trim().split(" ").map((l) => l[0]).take(2).join()
        : "";
  }

  static String capitalizeFirstLetter(String input) {
    if (input.isEmpty) return input;
    return input[0].toUpperCase() + input.substring(1);
  }

  static String capitalizeEachWord(String input) {
    return input
        .split(" ")
        .map((word) => capitalizeFirstLetter(word))
        .join(" ");
  }

  static String getMaskedNumber(String mobileNo) {
    if (RegExp(AllocatedAccountsConstants.kMobileNumberRegXText)
        .hasMatch(mobileNo)) {
      return "$kMaskingString${mobileNo.substring(6)}";
    }
    return mobileNo;
  }

  static List<ContactNumberEntity> getContactListMaskedMobileNumber(
      {required List<ContactNumberEntity> contactNumberEntity}) {
    if (contactNumberEntity.isNotEmpty) {
      for (var value in contactNumberEntity) {
        value.phoneNumber = getMaskedNumber(value.phoneNumber ?? "");
      }
    }
    return contactNumberEntity;
  }

  static String getEmpCodeLastFourCharacters() {
    String lastFourCharacterEmpCode = "";
    final empCode = UserSessionInfo().userInfoEntity.empCode;
    if (empCode != null) {
      lastFourCharacterEmpCode =
          empCode.length >= 4 ? empCode.substring(empCode.length - 4) : "";
    }
    return lastFourCharacterEmpCode;
  }

  static bool isUserHaveLimitedAccess() {
    return UserSessionInfo().userInfoEntity.isUserHasLimitedAccess;
  }

  static bool checkIfEmployeeHasResigned({required int days}) {
  final userEntity = UserSessionInfo().userInfoEntity;

  if (userEntity.endDate == null || userEntity.endDate!.isEmpty) {
    return false;
  }
  final parsedEndDate = DateFormat("dd-MM-yyyy").parse(userEntity.endDate!);
  final todayStart = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);

  final diff = todayStart.difference(parsedEndDate).abs();

  return diff.inDays <= days;
}

  static void _noNavigationAppDialogPopup(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_noNavigationApp"),
          image: AppAsset.technical_error,
          title: context.allocatedAccountLocalization.noNavigationAppTitle,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text:
                    context.allocatedAccountLocalization.noNavigationAppMessage,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }

  static Future<void> openMap(
      BuildContext context, double lat, double lng) async {
    if (lat == 0.0 && lng == 0.0) {
      return;
    }
    String url = "";
    String urlAppleMaps = "";
    if (Platform.isAndroid) {
      url = "$kAndroidGoogleMapsUrl$lat,$lng";
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else {
        if (context.mounted) {
          _noNavigationAppDialogPopup(context);
        }
      }
    } else {
      urlAppleMaps = "$kAppleMapsUrl$lat,$lng";
      url = "$kAppleGooleMapsUrl$lat,$lng";
      if (await canLaunchUrl(Uri.parse(url))) {
        await launchUrl(Uri.parse(url));
      } else if (await canLaunchUrl(Uri.parse(urlAppleMaps))) {
        await launchUrl(Uri.parse(urlAppleMaps));
      } else {
        if (context.mounted) {
          _noNavigationAppDialogPopup(context);
        }
      }
    }
  }
}
