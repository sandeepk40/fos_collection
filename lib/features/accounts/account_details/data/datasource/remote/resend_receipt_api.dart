import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../../model/resend_receipt_response_model.dart";
part "resend_receipt_api.g.dart";

@RestApi()
abstract class ResendReceiptApi {
  factory ResendReceiptApi(Dio dio) = _ResendReceiptApi;

  @POST("payment/resendreciept")
  Future<ResendReceiptResponseModel> resendReceipt({
    @Body() required Map<String, dynamic> requestValues,
  });
}
