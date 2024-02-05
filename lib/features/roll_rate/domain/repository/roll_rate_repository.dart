import "package:network/repository/models/result.dart";

import "../entities/roll_rate_page_entity.dart";

abstract class RollRateRepository {
  Future<Result<RollRatePageEntity>> fetchRollRateData();
}
