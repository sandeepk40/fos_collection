import "package:network/repository/models/result.dart";

import "../entities/disposition_history_entity.dart";

abstract class DispositionHistoryRepository {
  Future<Result<List<DispositionHistoryEntity>>> fetchDispositionHistory(
      String hpaNumber);
}
