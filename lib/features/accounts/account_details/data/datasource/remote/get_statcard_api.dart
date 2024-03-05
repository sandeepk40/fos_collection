import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../model/get_statcard_response_model.dart";
part "get_statcard_api.g.dart";

@RestApi()
abstract class GetStatCardApi {
  factory GetStatCardApi(Dio dio) = _GetStatCardApi;

  @GET("account/statcard")
  Future<GetStatCardResponseModel> fetchStatCardPDF({
    @Query("hpaNo") String? hpaNumber,
  });
}
