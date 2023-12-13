import "package:network/repository/models/result.dart";
import "../entities/hpa_search_entity.dart";
import "../entities/hpa_search_request_entity.dart";

abstract class HpaSearchRepository {
  Future<Result<HpaSearchEntity>> searchHpaNumberAccount(
        HpaSearchRequesttEntity? hpaSearchRequesttEntity);
}
