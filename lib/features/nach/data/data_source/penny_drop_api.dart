import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../model/verify_account_status_response_model.dart";

part "penny_drop_api.g.dart";

@RestApi()
abstract class PennyDropApi {
  factory PennyDropApi(Dio dio) = _PennyDropApi;

  @POST("bankaccount/verifyBankAccount")
  Future<VerifyAccountStatusResponseModel> verifyBankAccountStatus(
      {@Body() required Map<String, dynamic> requestValues});
}
