import "../entities/payment_history_entity.dart";
import "package:network/repository/models/result.dart";

abstract class PaymentHistoryRepository {
  Future<Result<PaymentHistoryEntity>> fetchPaymentHistory(
      {required String hpaNumber, required String branchCode});
}
