import "package:network/repository/models/result.dart";

import "../../data/model/cancel_pis_request_model.dart";
import "../entities/cancel_pis_entity.dart";

abstract class CancelPISRepository {
  Future<Result<CancelPISEntity>> cancelPis(
      CancelPayInSlipRequestModel cancelPayInSlipRequestModel);
}
