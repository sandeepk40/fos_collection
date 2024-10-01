import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/re_generate_otp_request_model.dart";
import "../../model/re_generate_otp_response_model.dart";

part "re_generate_otp_api.g.dart";

@RestApi()
abstract class RegenerateOtpApi {
  factory RegenerateOtpApi(Dio dio) = _RegenerateOtpApi;
  @POST("contact/regenerateotp")
  Future<RegenerateOtpResponseModel> requestReGenerateOtpCall(
      {@Body() required RegenerateOtpRequestModel? reGenerateOtpRequestModel});
}
