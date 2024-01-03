import "package:dio/dio.dart";
import "../../model/payment_history_response_model.dart";
import "package:retrofit/http.dart";

import "../../model/resend_receipt_response_model.dart";
part "payment_history_api.g.dart";

@RestApi()
abstract class PaymentHistoryApi {
  factory PaymentHistoryApi(Dio dio) = _PaymentHistoryApi;

  @GET("payment/paymenthistory")
  Future<PaymentHistoryResponseModel> fetchPaymentHistory({
    @Query("hpaNo") String? hpaNumber,
  });

  @POST("payment/resendreciept")
  Future<ResendReceiptResponseModel> recordPtp({
    @Body() required Map<String, dynamic> requestValues,
  });

}
