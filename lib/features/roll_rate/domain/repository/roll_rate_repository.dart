import "package:network/repository/models/result.dart";

import "../entities/roll_rate_entity.dart";

abstract class RollRateRepository {
  Future<Result<Map<String, List<RollRateEntity>?>>> fetchRollRateData();
}
