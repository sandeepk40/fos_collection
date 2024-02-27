import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/bank_branch_deposition_response_model.dart";
part "submit_bank_branch_deposition_api.g.dart";

@RestApi()
abstract class SubmitBankBranchDepositionApi {
  factory SubmitBankBranchDepositionApi(Dio dio) =
      _SubmitBankBranchDepositionApi;

  @POST("payment/submitpis")
  Future<BankBranchDepositionResponseModel> submitBankBranchDeposition({
    @Body() required Map<String, dynamic> requestValues,
  });
}
