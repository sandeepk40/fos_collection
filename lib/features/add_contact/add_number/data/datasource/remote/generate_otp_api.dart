import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../../model/generate_otp_request_model.dart";
import "../../model/generate_otp_response_model.dart";

part "generate_otp_api.g.dart";

@RestApi()
abstract class GenerateOtpApi {
  factory GenerateOtpApi(Dio dio) = _GenerateOtpApi;
  @POST("contact/generateotp")
  Future<GenerateOtpResponseModel> requestGenerateOtpCall(
      {@Body() required GenerateOtpRequestModel? generateOtpRequestModel});
}
