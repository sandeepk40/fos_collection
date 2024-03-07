import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../model/get_bank_accounts_response_model.dart";
import "../model/verify_account_status_response_model.dart";

part "get_bank_accounts_api.g.dart";

@RestApi()
abstract class GetBankAccountsApi {
  factory GetBankAccountsApi(Dio dio) = _GetBankAccountsApi;

  @GET("bankaccount/getaccounts")
  Future<GetBankAccountsResponseModel> getBankAccounts(
      {@Query("hpaNo") String? hpaNo});

  @POST("bankaccount/verifyBankAccount")
  Future<VerifyAccountStatusResponseModel> verifyBankAccountStatus(
      {@Body() required Map<String, dynamic> requestValues});
}
