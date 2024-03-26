import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/get_error_receipts_response_model.dart";
part "get_error_receipts_api.g.dart";

@RestApi()
abstract class GetErrorReceiptsApi {
  factory GetErrorReceiptsApi(Dio dio) = _GetErrorReceiptsApi;

  @GET("payment/error-receipts")
  Future<GetErrorReceiptsResponseModel> getErrorReceiptsService();
}
