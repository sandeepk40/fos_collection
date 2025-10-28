import "package:network/repository/models/result.dart";

import "../entities/sme_home_screen_entity.dart";

abstract class SmeDashboardRepository {
  Future<Result<SmeHomeScreenEntity>> fetchSmeDashboardDetails({
    String? sapCode,
  });
}
