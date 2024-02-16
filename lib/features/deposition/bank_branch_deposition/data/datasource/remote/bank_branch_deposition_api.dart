import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/bank_branch_deposition_response_model.dart";
import "../../model/mmfsl_branch_response_model.dart";
import "../../model/user_mapped_bank_response_model.dart";

part "bank_branch_deposition_api.g.dart";

@RestApi()
abstract class BankBranchDepositionApi {
  factory BankBranchDepositionApi(Dio dio) = _BankBranchDepositionApi;

  @POST("payment/submitpis")
  Future<BankBranchDepositionResponseModel> submitBankBranchDeposition({
    @Body() required Map<String, dynamic> requestValues,
  });

  @GET("users/userBankDetails")
  Future<UserMappedBankResponseModel> getBankListMappedToUser();

  @GET("universal-master-service/v1/branches")
  Future<MMFSLBranchResponseModel> getMMFSLBranches();
}
