import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../../model/cancel_pis_request_model.dart";
import "../../model/cancel_pis_response_model.dart";
part "cancel_pay_in_slip_api.g.dart";

@RestApi()
abstract class CancelPISApi {
  factory CancelPISApi(Dio dio) = _CancelPISApi;

  @POST("payment/cancelpis")
  Future<CancelPayInSlipResponseModel> cancelPayInSlipService(
      {@Body()
          required CancelPayInSlipRequestModel cancelPayInSlipRequestModel});
}
