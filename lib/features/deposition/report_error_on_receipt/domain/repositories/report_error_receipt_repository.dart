import "package:network/repository/models/result.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

abstract class ReportErrReceiptRepository {
  Future<Result<List<ReceiptDataEntity>>> reportErrorReceipt(
      List<String> receiptNos);
}
