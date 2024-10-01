import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../../model/verify_otp_request_model.dart";
import "../../model/verify_otp_response_model.dart";

part "verify_otp_api.g.dart";

@RestApi()
abstract class VerifyOtpApi {
  factory VerifyOtpApi(Dio dio) = _VerifyOtpApi;
  @POST("contact/verifyotp")
  Future<VerifyOtpResponseModel> requestVerifyOtpCall(
      {@Body() required VerifyOtpRequestModel? verifyOtpRequestModel});
}
