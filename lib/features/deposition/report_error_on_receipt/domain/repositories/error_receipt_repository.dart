import "package:network/repository/models/result.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

abstract class ErrorReceiptRepository {
  Future<Result<ReceiptDataEntity>> fetchErrorReceiptDetails();
}
