import "package:network/repository/models/result.dart";

import "../entities/srp_entity.dart";

abstract class SRPRepository {
  Future<Result<SRPDataEntity>> fetchSRPAccounts();
}
