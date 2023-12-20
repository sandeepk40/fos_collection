import "package:network/repository/models/result.dart";

import "../../data/model/create_pay_in_slip_request_model.dart";
import "../entities/create_pay_in_slip_entity.dart";

abstract class CreatePayInSlipRepository {
  Future<Result<CreatePayInSlipEntity>> createPayInSlip(
      CreatePayInSlipRequestModel createPayInSlipRequestModel);
}
