import "package:network/repository/models/result.dart";

import "../entities/roll_rate_entity.dart";

abstract class RoleRateRepository {
  Future<Result<RollRateEntity>> fetchRollRateData();
}
