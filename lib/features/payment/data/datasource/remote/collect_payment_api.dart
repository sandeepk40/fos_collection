import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/collect_payment_res_model.dart";
import "../../model/receipt_number_res_model.dart";

part "collect_payment_api.g.dart";

@RestApi()
abstract class CollectPaymentApi {
  factory CollectPaymentApi(Dio dio) = _CollectPaymentApi;

  @GET("collections/v1/payment/get-receipt-number")
  Future<ReceiptNumberResponseModel> getReceiptNumber({
    @Query("accountType") required String requestType,
  });

  @POST("collections/v1/payment/submitpayment")
  Future<CollectPaymentResponseModel> submitPayment({
    @Header("idempotencyId") required int idempotencyId,
    @Body() required Map<String, dynamic> requestValues,
  });
}
