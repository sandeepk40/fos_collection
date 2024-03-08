import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../model/add_bank_account_response_model.dart";

part "add_bank_account_api.g.dart";

@RestApi()
abstract class AddBankAccountApi {
  factory AddBankAccountApi(Dio dio) = _AddBankAccountApi;

  @POST("bankaccount/addaccount")
  Future<AddBankAccountResponseModel> addBankAccount(
      {@Body() required Map<String, dynamic> requestValues});
}
