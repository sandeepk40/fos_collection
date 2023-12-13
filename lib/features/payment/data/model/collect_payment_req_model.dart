import "../../../../core/constants/app_strings.dart";
import "../../domain/entities/collect_payment_entity.dart";

class CollectPaymentRequestMapper {
  static String paymentMode = "paymentMode";
  // mobileNumber
  /// transactionDetails   // transactionType, insuranceType, amountTobeCollected

  /// denominationDetails // value, count, Amount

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
    var collectPaymentMap = (paymentEntity.recordPtpEntity?.toJson() ?? {});
    if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name ==
        kCash) {
      collectPaymentMap[totalNoOfCoinsAndNotes] =
          paymentEntity.totalNoOfCoinsAndNotes;
      collectPaymentMap[totalReceivedAmount] =
          paymentEntity.totalReceivedAmount;
      collectPaymentMap[amountToBeReturned] = paymentEntity.amountToBeReturned;
    } else {
      if (paymentEntity.recordPtpEntity.selectSubDispositionEntity!.name ==
          kDD) {
        collectPaymentMap[ddNumber] = paymentEntity.ddNumber;
        collectPaymentMap[ddDate] = paymentEntity.calenderDate;
      } else if (paymentEntity
              .recordPtpEntity.selectSubDispositionEntity!.name ==
          kCheque) {
        collectPaymentMap[chequeNumber] = paymentEntity.chequeNumber;
        collectPaymentMap[chequeDate] = paymentEntity.calenderDate;
      }
      collectPaymentMap[accountHolderName] = paymentEntity.accountHolderName;
      collectPaymentMap[accountNumber] = paymentEntity.accountNumber;
      collectPaymentMap[ifscCode] = paymentEntity.ifsc;
      collectPaymentMap[bankName] = paymentEntity.bankName;
      collectPaymentMap[branchName] = paymentEntity.branchName;
    }
    collectPaymentMap[totalTransactionAmount] =
        paymentEntity.totalTransactionAmount;
    return collectPaymentMap;
  }
}
