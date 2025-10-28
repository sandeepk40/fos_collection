import "package:dio/dio.dart";
import "../../model/sme_payment_history_response_model.dart";
import "package:retrofit/retrofit.dart";

part "sme_payment_history_api.g.dart";

@RestApi()
abstract class SmePaymentHistoryApi {
  factory SmePaymentHistoryApi(Dio dio) = _SmePaymentHistoryApi;

  @GET("sme/paymenthistory")
  Future<SmePaymentHistoryResponseModel> fetchPaymentHistory({
    @Query("hpaNo") String? hpaNumber,
  });
}
