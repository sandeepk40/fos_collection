
import "package:dio/dio.dart";
import "package:fos_collection/features/account_details/data/model/payment_history_response_model.dart";
import "package:retrofit/http.dart";
part "payment_history_api.g.dart";


@RestApi()
abstract class PaymentHistoryApi {
  factory PaymentHistoryApi(Dio dio) = _PaymentHistoryApi;

  @GET("collections/v1/payment/paymenthistory")
  Future<PaymentHistoryResponseModel> fetchPaymentHistory({
    @Query("hpaNo") String? hpaNumber,
  });


}