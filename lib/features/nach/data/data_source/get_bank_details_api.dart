import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../model/get_bank_details_request_model.dart";
import "../model/get_bank_details_response_model.dart";

part "get_bank_details_api.g.dart";

@RestApi()
abstract class GetBankDetailsApi {
  factory GetBankDetailsApi(Dio dio) = _GetBankDetailsApi;

  @GET("nach/getaccounts")
  Future<GetBankDetailsResponseModel> getBankDetails(
      {@Body() required GetBankDetailsRequestModel requestModel});
}
