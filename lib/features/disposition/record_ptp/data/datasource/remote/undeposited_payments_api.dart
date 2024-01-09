import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../../model/undeposited_payments_response_model.dart";
part "undeposited_payments_api.g.dart";

@RestApi()
abstract class UnDepositedPaymentsApi {
  factory UnDepositedPaymentsApi(Dio dio) = _UnDepositedPaymentsApi;

  @GET("payment/undepositedpayments")
  Future<UnDepositedPaymentsResponseModel> getUnDepositedPayments();
}
