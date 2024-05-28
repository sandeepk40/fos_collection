import "package:network/repository/models/result.dart";

import "../../data/model/rectify_pis_request_model.dart";
import "../enitities/rectify_pis_entity.dart";

abstract class RectifyPisRepository {
  Future<Result<RectifyPisEntity>> fetchRectifiedPisDetails(
      {required RectifyPisRequestModel rectifyPisRequestModel});
}
