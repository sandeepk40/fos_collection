import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/user_mapped_bank_response_model.dart";

part "user_bank_list_api.g.dart";

@RestApi()
abstract class UserBankListApi {
  factory UserBankListApi(Dio dio) = _UserBankListApi;

  @GET("users/userBankDetails")
  Future<UserMappedBankResponseModel> getBankListMappedToUser({
    @Query("branchCode") required String branchCode,
  });
}
