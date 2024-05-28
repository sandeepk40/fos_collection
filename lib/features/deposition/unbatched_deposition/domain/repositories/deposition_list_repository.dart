import "package:network/repository/models/result.dart";
import "../entities/deposition_entity.dart";

abstract class DepositionPaymentRepository {
  Future<Result<DepositionEntity>> fetchDepositionPayment();
}
