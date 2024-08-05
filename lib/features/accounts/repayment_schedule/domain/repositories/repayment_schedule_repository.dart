import "package:network/repository/models/result.dart";

import "../../data/model/repayment_schedule_request_model.dart";
import "../entities/repayment_schedule_list_entity.dart";

abstract class RepaymentScheduleRepository {
  Future<Result<RepaymentScheduleListEntity>> fetchRepaymentSchedule(
      {RepaymentScheduleRequestModel? repaymentScheduleRequestModel});
}
