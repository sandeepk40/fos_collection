import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../../model/error_receipt_response_model.dart";

part "error_receipt_api.g.dart";

@RestApi()
abstract class ErrorReceiptApi {
  factory ErrorReceiptApi(Dio dio) = _ErrorReceiptApi;

  @GET("payment/recentreceipt")
  Future<ErrorReceiptResponseModel> getErrorReceiptDetails();
}
