import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/rejected_receipts_response_model.dart";

part "get_rejected_receipts_api.g.dart";

@RestApi()
abstract class RejectedReceiptsApi {
  factory RejectedReceiptsApi(Dio dio) = _RejectedReceiptsApi;

  @GET("payment/rejectedreceipts")
  Future<RejectedReceiptsResponseModel> getRejectedReceipts();
}
