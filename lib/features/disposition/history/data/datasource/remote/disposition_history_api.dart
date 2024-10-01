import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/disposition_history_res_model.dart";

part "disposition_history_api.g.dart";

@RestApi()
abstract class DispositionHistoryApi {
  factory DispositionHistoryApi(Dio dio) = _DispositionHistoryApi;

  @GET("disposition/dispositionhistory")
  Future<DispositionHistoryRespModel> fetchDispositionHistory(
    @Query("hpaNo") String? hpaNumber,
  );
}
