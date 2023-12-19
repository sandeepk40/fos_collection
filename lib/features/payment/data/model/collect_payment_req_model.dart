import "package:realm/realm.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/file_handler.dart";
import "../../../allocated_accountsync/data/models/collect_payment_db.dart";
import "../../domain/entities/collect_payment_entity.dart";

class CollectPaymentRequestMapper {
  CollectPaymentRequestMapper({required FileHandler fileHandler});

  static String paymentMode = "paymentMode";

  // mobileNumber
  static String transactionDetails =
      "transactionDetails"; // transactionType, insuranceType, amountTobeCollected
  static String transactionType = "transactionType";
  static String insuranceType = "insuranceType";
  static String amountTobeCollected = "amountTobeCollected";

  static String denominationDetails =
      "denominationDetails"; // value, count, Amount

  static String value = "value";
  static String count = "count";
  static String Amount = "Amount";

  static String accountHolderName = "accountHolderName";
  static String accountNumber = "accountNumber";
  static String chequeNumber = "chequeNumber";
  static String chequeDate = "chequeDate";
  static String ifscCode = "ifscCode";
  static String bankName = "bankName";
  static String receiptNo = "receiptNo";
  static String branchName = "branchName";
  static String ddNumber = "ddNumber";
  static String ddDate = "ddDate";
  static String loanAccountType = "loanAccountType";
  static String totalNoOfCoinsAndNotes = "totalNoOfCoinsAndNotes";
  static String totalReceivedAmount = "totalReceivedAmount";
  static String totalTransactionAmount = "totalTransactionAmount";
  static String amountToBeReturned = "amountToBeReturned";

  static Map<String, dynamic> toJson(CollectionPaymentEntity paymentEntity) {
    var collectPaymentMap = (paymentEntity.recordPtpEntity.toJson() ?? {});
    String selectSubDispositionType =
        paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name;
    if (selectSubDispositionType == kCash) {
      collectPaymentMap[totalNoOfCoinsAndNotes] =
          paymentEntity.totalNoteAndCoins;
      collectPaymentMap[totalReceivedAmount] =
          paymentEntity.totalReceivedAmount;
      collectPaymentMap[amountToBeReturned] = paymentEntity.amountToBeRefunded;

      List<Map<String, dynamic>> listDenominationDetails = [];
      paymentEntity.denominationList?.forEach(
        (element) {
          Map<String, dynamic> denominationDetails = {
            value: element.value,
            count: element.quantity,
            Amount: element.total,
          };
          listDenominationDetails.add(denominationDetails);
        },
      );

      if (transactionDetails.length > 0) {
        collectPaymentMap[denominationDetails] = listDenominationDetails;
      }
    } else {
      if (selectSubDispositionType == kDD) {
        collectPaymentMap[ddNumber] = paymentEntity.ddNumber;
        collectPaymentMap[ddDate] = paymentEntity.calenderDate;
      } else if (selectSubDispositionType == kCheque) {
        collectPaymentMap[chequeNumber] = paymentEntity.chequeNumber;
        collectPaymentMap[chequeDate] = paymentEntity.calenderDate;
      }
      collectPaymentMap[accountHolderName] = paymentEntity.accountHolderName;
      collectPaymentMap[accountNumber] = paymentEntity.accountNumber;
      collectPaymentMap[ifscCode] = paymentEntity.ifsc;
      collectPaymentMap[bankName] = paymentEntity.bankName;
      collectPaymentMap[branchName] = paymentEntity.branchName;

      List<Map<String, dynamic>> listTransactionDetails = [];
      paymentEntity.transactionList?.forEach(
        (element) {
          Map<String, dynamic> transactionDetail = {
            transactionType: element.name,
            insuranceType: element.insurance,
            amountTobeCollected: element.value,
          };
          listTransactionDetails.add(transactionDetail);
        },
      );
      if (transactionDetails.isNotEmpty) {
        collectPaymentMap[transactionDetails] = listTransactionDetails;
      }
    }
    collectPaymentMap[totalTransactionAmount] =
        paymentEntity.totalTransactionAmount;
    collectPaymentMap[receiptNo] = paymentEntity.paymentReceiptNumber;
    collectPaymentMap[loanAccountType] = paymentEntity.recordPtpEntity.hpaSearchEntity?.accountType;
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
