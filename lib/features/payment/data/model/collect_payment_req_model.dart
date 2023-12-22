import "dart:ffi";

import "package:realm/realm.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/file_handler.dart";
import "../../../allocated_accountsync/data/models/collect_payment_db.dart";
import "../../../allocated_accountsync/data/models/record_ptp_request_mapper.dart";
import "../../domain/entities/collect_payment_entity.dart";

class CollectPaymentRequestMapper {
  late FileHandler fileHandler;

  CollectPaymentRequestMapper({required this.fileHandler});

  // Not used in ptp -> addressVisitied, numberContacted
  // Value already getting in ptp -> paymentMode, mobileNumber
  static String mobileNumberKey = "mobileNumber"; //TODO: Need to set the value
  static String paymentMode = "paymentMode";

  static String transactionDetailsKey =
      "transactionDetails"; // transactionType, insuranceType, amountTobeCollected
  static String transactionTypeKey = "transactionType";
  static String insuranceTypeKey = "insuranceType";
  static String amountTobeCollectedKey = "amountTobeCollected";

  static String denominationDetailsKey =
      "denominationDetails"; // value, count, Amount

  static String valueKey = "value";
  static String countKey = "count";
  static String amountKey = "Amount";

  static String accountHolderNameKey = "accountHolderName";
  static String accountNumberKey = "accountNumber";
  static String chequeNumberKey = "chequeNumber";
  static String chequeDateKey = "chequeDate";
  static String ifscCodeKey = "ifscCode";
  static String bankNameKey = "bankName";
  static String receiptNoKey = "receiptNo";
  static String branchNameKey = "branchName";
  static String ddNumberKey = "ddNumber";
  static String ddDateKey = "ddDate";
  static String loanAccountTypeKey = "loanAccountType";
  static String totalNoOfCoinsAndNotesKey = "totalNoOfCoinsAndNotes";
  static String totalReceivedAmountKey = "totalReceivedAmount";
  static String totalTransactionAmountKey = "totalTransactionAmount";
  static String amountToBeReturnedKey = "amountToBeReturned";

  // Need to confirm
  static String totalOverdueAmountKey = "totalOverdueAmount";

  static Map<String, dynamic> toJson(CollectionPaymentEntity paymentEntity) {
    var collectPaymentMap = paymentEntity.recordPtpEntity.toJson();
    String selectSubDispositionType =
        paymentEntity.recordPtpEntity.selectSubDispositionEntity?.name ?? "";
    if (selectSubDispositionType == kCash) {
      collectPaymentMap[totalNoOfCoinsAndNotesKey] =
          paymentEntity.totalNoteAndCoins;
      collectPaymentMap[totalReceivedAmountKey] =
          paymentEntity.totalReceivedAmount;
      collectPaymentMap[amountToBeReturnedKey] =
          paymentEntity.amountToBeReturned;

      List<Map<String, dynamic>> listDenominationDetails = [];
      paymentEntity.denominationList?.forEach(
        (element) {
          Map<String, dynamic> denominationDetails = {
            valueKey: double.tryParse(element.value) ?? 0,
            countKey: element.quantity,
            amountKey: element.total,
          };
          listDenominationDetails.add(denominationDetails);
        },
      );

      if (listDenominationDetails.isNotEmpty) {
        collectPaymentMap[denominationDetailsKey] = listDenominationDetails;
      }
    } else {
      if (selectSubDispositionType == kDD) {
        collectPaymentMap[ddNumberKey] = paymentEntity.ddNumber;
        collectPaymentMap[ddDateKey] = paymentEntity.calenderDate;
      } else if (selectSubDispositionType == kCheque) {
        collectPaymentMap[chequeNumberKey] = paymentEntity.chequeNumber;
        collectPaymentMap[chequeDateKey] = paymentEntity.calenderDate;
      }
      collectPaymentMap[accountHolderNameKey] = paymentEntity.accountHolderName;
      collectPaymentMap[accountNumberKey] = paymentEntity.accountNumber;
      collectPaymentMap[ifscCodeKey] = paymentEntity.ifsc;
      collectPaymentMap[bankNameKey] = paymentEntity.bankName;
      collectPaymentMap[branchNameKey] = paymentEntity.branchName;
    }

    List<Map<String, dynamic>> listTransactionDetails = [];
    paymentEntity.transactionList?.forEach(
      (element) {
        Map<String, dynamic> transactionDetail = {
          transactionTypeKey: element.name,
          insuranceTypeKey: element.insurance,
          amountTobeCollectedKey: element.value,
        };
        listTransactionDetails.add(transactionDetail);
      },
    );
    if (listTransactionDetails.isNotEmpty) {
      collectPaymentMap[transactionDetailsKey] = listTransactionDetails;
    }

    collectPaymentMap[totalTransactionAmountKey] =
        paymentEntity.totalTransactionAmount;
    collectPaymentMap[receiptNoKey] =
        int.parse(paymentEntity.paymentReceiptNumber ?? "0");
    collectPaymentMap[loanAccountTypeKey] =
        paymentEntity.recordPtpEntity.hpaNumberEntity?.accountType;
    collectPaymentMap[totalOverdueAmountKey] = double.tryParse(
        paymentEntity.recordPtpEntity.hpaNumberEntity?.overDueAmount ?? "");
    collectPaymentMap[mobileNumberKey] = paymentEntity.contactNumber;
    collectPaymentMap[paymentMode] = paymentEntity
        .recordPtpEntity.selectSubDispositionEntity?.name
        .toUpperCase();
    return collectPaymentMap;
  }

  Future<Map<String, dynamic>> toJsonFromOffline(
      {required CollectPaymentDB dbModel, required String receiptNo}) async {
    //TODO: Need to implement
    return {};
  }

  Future<CollectPaymentDB> createCollectPayment(
      {required CollectionPaymentEntity paymentEntity}) async {
    //TODO: Need to implement
    return CollectPaymentDB(
      ObjectId().toString(),
    );
  }
}
