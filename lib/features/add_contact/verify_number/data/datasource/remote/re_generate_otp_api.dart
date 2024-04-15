import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/re_generate_otp_request_model.dart";
import "../../model/re_generate_otp_response_model.dart";

part "re_generate_otp_api.g.dart";

@RestApi()
abstract class ReGenerateOtpApi {
  factory ReGenerateOtpApi(Dio dio) = _ReGenerateOtpApi;
  @POST("contact/regenerateotp")
  Future<ReGenerateOtpResponseModel> requestReGenerateOtpCall(
      {@Body() required ReGenerateOtpRequestModel? reGenerateOtpRequestModel});
}