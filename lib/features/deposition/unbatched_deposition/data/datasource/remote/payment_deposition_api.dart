import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../../model/deposition_response_model.dart";
part "payment_deposition_api.g.dart";

@RestApi()
abstract class DepositionPaymentApi {
  factory DepositionPaymentApi(Dio dio) = _DepositionPaymentApi;

  @GET("payment/paymentfordeposition")
  Future<DepositionResponseModel> fetchPaymentDepositionList();
}
