import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../model/sme_account_details_response_model.dart";

part "sme_account_details_api.g.dart";

@RestApi()
abstract class SmeAccountDetailsApi {
  factory SmeAccountDetailsApi(Dio dio) = _SmeAccountDetailsApi;

  @GET("sme/accountdetails")
  Future<SmeAccountDetailsResponseModel> fetchAccountDetails({
    @Query("hpaNo") String? hpaNumber,
  });
}
