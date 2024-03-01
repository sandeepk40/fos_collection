import "package:network/repository/models/result.dart";
import "../entities/payment_history_entity.dart";

abstract class ResendReceiptRepository {
  Future<Result<dynamic>> resendReceipt(
      {String? hpaNumber,
      String? receiptEmail,
        String? clusterId,
      PaymentHistoryItemEntity? paymentItemEntity});
}
