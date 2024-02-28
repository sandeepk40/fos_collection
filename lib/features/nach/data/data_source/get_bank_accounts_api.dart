import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../model/get_bank_accounts_request_model.dart";
import "../model/get_bank_accounts_response_model.dart";

part "get_bank_accounts_api.g.dart";

@RestApi()
abstract class GetBankAccountsApi {
  factory GetBankAccountsApi(Dio dio) = _GetBankAccountsApi;

  @GET("nach/getaccounts")
  Future<GetBankAccountsResponseModel> getBankAccounts(
      {@Body() required GetBankAccountsRequestModel requestModel});
}
