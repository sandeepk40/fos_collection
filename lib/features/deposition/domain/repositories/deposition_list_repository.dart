import "package:network/repository/models/result.dart";

import '../entities/deposition_unbatched_payment_entity.dart';

abstract class DepositionUnBatchedPaymentRepository {
  Future<Result<DepositionUnBatchedPaymentEntity>> fetchUnBatchedPayments();
}
