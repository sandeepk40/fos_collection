import "package:network/repository/models/result.dart";

import "../entities/error_receipts_entity.dart";

abstract class GetErrorReceiptsRepository {
  Future<Result<ErrorReceiptsEntity>> getGetErrorReceipts();
}
