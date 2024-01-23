import "package:network/repository/models/result.dart";

import "../entities/ptp_mom_history_entity.dart";

abstract class PtpMomHistoryRepository {
  Future<Result<PtpMomHistoryDataEntity>> fetchPtpMomHistory(String hpaNumber);
}
