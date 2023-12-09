import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/deposition_list_response_model.dart";
part "deposition_list_api.g.dart";

@RestApi()
abstract class DepositionListApi {
  factory DepositionListApi(Dio dio) = _DepositionListApi;

  @GET("collections/v1/deposition") //TODO: add for deposition
  Future<DepositionListResponseModel> fetchUnBatchedPaymentsList();
}
