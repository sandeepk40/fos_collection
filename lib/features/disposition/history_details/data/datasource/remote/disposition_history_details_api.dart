import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/disposition_history_details_res_model.dart";

part "disposition_history_details_api.g.dart";

@RestApi()
abstract class DispositionHistoryDetailsApi {
  factory DispositionHistoryDetailsApi(Dio dio) = _DispositionHistoryDetailsApi;

  @GET("disposition/dispositionhistory/details")
  Future<DispositionHistoryDetailsRespModel> fetchPtpMomHistory(
    @Query("hpaNo") String? hpaNumber,
    @Query("requestReferenceNumber") String? requestReferenceNumber,
  );
}
