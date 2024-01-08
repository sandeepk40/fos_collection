import "package:network/repository/models/result.dart";

import "../entities/undeposited_payments_entity.dart";

abstract class UnDepositedPaymentsRepository {
  Future<Result<List<UnDepositedPaymentsEntity>>> fetchUnDepositedPayments();
}
