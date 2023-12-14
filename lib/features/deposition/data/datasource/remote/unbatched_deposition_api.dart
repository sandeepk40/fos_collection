import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/create_pay_in_slip_request_model.dart";
import "../../model/create_pay_in_slip_response_model.dart";
import "../../model/deposition_list_response_model.dart";
part "unbatched_deposition_api.g.dart";

@RestApi()
abstract class UnBatchedDepositionApi {
  factory UnBatchedDepositionApi(Dio dio) = _UnBatchedDepositionApi;

  @GET("collections/v1/bff/payment/unbatched")
  Future<DepositionListResponseModel> fetchUnBatchedPaymentsList();
}
