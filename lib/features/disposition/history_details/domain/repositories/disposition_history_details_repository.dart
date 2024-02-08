import "package:network/repository/models/result.dart";

import "../entities/disposition_history_details_entity.dart";

abstract class DispositionHistoryDetailsRepository {
  Future<Result<DispositionHistoryDetailsEntity>> fetchDispositionHistoryDetails(
      String hpaNumber,String referenceNumber);
}
