import "package:network/repository/models/result.dart";

import "../../data/model/create_pay_in_slip_request_model.dart";
import "../entities/create_pay_in_slip_entity.dart";
import '../entities/deposition_unbatched_payment_entity.dart';

abstract class DepositionUnBatchedPaymentRepository {
  Future<Result<DepositionUnBatchedPaymentEntity>> fetchUnBatchedPayments();
  Future<Result<CreatePayInSlipEntity>> createPayInSlip(
      CreatePayInSlipRequestModel createPayInSlipRequestModel);
}
