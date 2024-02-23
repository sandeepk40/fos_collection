import "../../../../../core/utils/date_time_helper.dart";
import "../../domain/entities/payment_history_entity.dart";

class ResendReceiptRequestMapper {
  static String hpaNumberKey = "hpaNumber";
  static String paymentModeKey = "paymentMode";
  static String receiptNoKey = "receiptNo";
  static String recipientMailKey = "recipientMail";
  static String recipientMobileKey = "recipientMobile";
  static String amountKey = "amount";
  static String receivedDateKey = "receivedDate";
  static String clusterIdKey = "clusterId";

  static Map<String, dynamic> toJson(PaymentHistoryItemEntity? paymentEntity,
      String? hpaNo, String? recipientMail,String? clusterId) {
    Map<String, dynamic> request = {};
    request[hpaNumberKey] = hpaNo ?? "";
    request[recipientMailKey] = recipientMail ?? "";
    request[paymentModeKey] = paymentEntity?.paymentMode ?? "";
    request[receiptNoKey] = paymentEntity?.receiptNo ?? "";
    request[amountKey] = paymentEntity?.amount ?? 0.0;
    request[recipientMobileKey] = paymentEntity?.mobileNo ?? "";
    request[receivedDateKey] = paymentEntity?.paymentDate ?? "";
    request[clusterIdKey] = clusterId ?? "";
    return request;
  }
}
