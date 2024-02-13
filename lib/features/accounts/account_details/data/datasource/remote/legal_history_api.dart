import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/legal_history_response_model.dart";
part "legal_history_api.g.dart";

@RestApi()
abstract class LegalHistoryApi {
  factory LegalHistoryApi(Dio dio) = _LegalHistoryApi;

  @GET("account/legalhistory")
  Future<LegalHistoryResponseModel> getLegalHistory({
    @Query("container_key") String? containerKey,
    @Query("HPANo") String? hpaNumber,
    @Query("doc_sub_type") String? docSubType,
  });
}
