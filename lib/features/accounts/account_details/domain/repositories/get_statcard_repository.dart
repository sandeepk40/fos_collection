import "package:network/repository/models/result.dart";

import "../../data/model/get_statcard_request_model.dart";
import "../entities/get_statcard_entity.dart";

abstract class GetStatCardRepository {
  Future<Result<GetStatCardEntity>> getStatCardPDF(
      {GetStatCardRequestModel? getStatCardRequestModel});
}
