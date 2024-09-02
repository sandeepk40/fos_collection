import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../model/repayment_schedule_response_model.dart";
part "repayment_schedule_api.g.dart";

@RestApi()
abstract class RepaymentScheduleApi {
  factory RepaymentScheduleApi(Dio dio) = _RepaymentScheduleApi;

  @GET("account/repaymentschedule")
  Future<RepaymentScheduleResponseModel> fetchRepaymentSchedule({
    @Query("hpaNo") String? hpaNumber,
  });
}
