import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../model/emandate_response_model.dart";

part "ach_mandate_api.g.dart";

@RestApi()
abstract class AchMandateApi {
  factory AchMandateApi(Dio dio) = _AchMandateApi;

  @POST("bankaccount/sendEmandateSMS")
  Future<EMandateResponseModel> getEMandateResult(
      {@Query("mobileNumber") String? mobileNumber,
      @Query("requestType") String? requestType,
      @Query("loanAccountNumber") String? loanAccountNumber});
}
