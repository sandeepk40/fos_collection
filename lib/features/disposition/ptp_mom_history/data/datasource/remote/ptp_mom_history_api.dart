import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/ptp_mom_history_res_model.dart";

part "ptp_mom_history_api.g.dart";

@RestApi()
abstract class PtpMomHistoryApi {

  factory PtpMomHistoryApi(Dio dio) = _PtpMomHistoryApi;

  @GET("disposition/dispositionhistory")
  Future<PtpMomHistoryRespModel> fetchPtpMomHistory(@Query("hpaNo") String? hpaNumber,);
}