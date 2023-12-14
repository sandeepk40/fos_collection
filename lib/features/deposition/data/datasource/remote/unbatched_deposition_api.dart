import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../../model/deposition_response_model.dart";
part "unbatched_deposition_api.g.dart";

@RestApi()
abstract class UnBatchedDepositionApi {
  factory UnBatchedDepositionApi(Dio dio) = _UnBatchedDepositionApi;

  @GET("collections/v1/bff/payment/unbatched")
  Future<DepositionResponseModel> fetchUnBatchedPaymentsList();
}
