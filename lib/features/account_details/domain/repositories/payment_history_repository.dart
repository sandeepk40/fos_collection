import "package:fos_collection/features/account_details/domain/entities/payment_history_entity.dart";
import "package:network/repository/models/result.dart";

abstract class PaymentHistoryRepository {
  Future<Result<PaymentHistoryEntity>> fetchPaymentHistory({String? hpaNumber});
}
