import "package:network/repository/models/result.dart";

import "../entities/landing_collections_entity.dart";

abstract class LandingCollectionRepository {
  Future<Result<LandingCollectionsEntity>> fetchLandingCollectionsData();
}
