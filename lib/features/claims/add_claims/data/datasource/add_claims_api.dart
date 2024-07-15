import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../model/submit_claims_request_model.dart";
import "../model/submit_claims_response_model.dart";
// import "package:network/repository/models/result.dart";

part "add_claims_api.g.dart";

@RestApi()
abstract class AddClaimsApi {
  factory AddClaimsApi(Dio dio) = _AddClaimsApi;
  @POST("users/submitclaims")
  Future<SubmitClaimsResponseModel> addClaimsDetials(
      {@Body() required SubmitClaimsRequest submitClaimsRequestModel});
}
