import "package:network/repository/models/result.dart";
import "../entities/unbatched_payment_entity.dart";

abstract class DepositionUnBatchedPaymentRepository {
  Future<Result<UnBatchedPaymentEntity>> fetchUnBatchedPayments();
}
