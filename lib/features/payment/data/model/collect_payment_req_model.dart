import "package:realm/realm.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/file_handler.dart";
import "../../../allocated_accountsync/data/models/collect_payment_db.dart";
import "../../domain/entities/collect_payment_entity.dart";

class CollectPaymentRequestMapper {
  late FileHandler fileHandler;

  CollectPaymentRequestMapper({required this.fileHandler});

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
  static String amount = "Amount";

  static String accountHolderName = "accountHolderName";
  static String accountNumber = "accountNumber";
  static String chequeNumber = "chequeNumber";
  static String chequeDate = "chequeDate";
  static String ifscCode = "ifscCode";
  static String bankName = "bankName";
  static String branchName = "branchName";
  static String ddNumber = "ddNumber";
  static String ddDate = "ddDate";
  static String totalNoOfCoinsAndNotes = "totalNoOfCoinsAndNotes";
  static String totalReceivedAmount = "totalReceivedAmount";
  static String totalTransactionAmount = "totalTransactionAmount";
  static String amountToBeReturned = "amountToBeReturned";

  static Map<String, dynamic> toJson(CollectionPaymentEntity paymentEntity) {
    var collectPaymentMap = paymentEntity.recordPtpEntity.toJson();
    String selectSubDispositionType =
        paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name;
    if (selectSubDispositionType == kCash) {
      collectPaymentMap[totalNoOfCoinsAndNotes] =
          paymentEntity.totalNoOfCoinsAndNotes;
      collectPaymentMap[totalReceivedAmount] =
          paymentEntity.totalReceivedAmount;
      collectPaymentMap[amountToBeReturned] = paymentEntity.amountToBeReturned;

      List<Map<String, dynamic>> listDenominationDetails = [];
      paymentEntity.denominationList?.forEach(
        (element) {
          Map<String, dynamic> denominationDetails = {
            value: element.value,
            count: element.quantity,
            amount: element.total,
          };
          listDenominationDetails.add(denominationDetails);
        },
      );

      if (transactionDetails.isNotEmpty) {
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
