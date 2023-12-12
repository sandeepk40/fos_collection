import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/create_pay_in_slip_request_model.dart";
import "../../model/create_pay_in_slip_response_model.dart";
import "../../model/deposition_list_response_model.dart";
part "deposition_list_api.g.dart";

@RestApi()
abstract class DepositionListApi {
  factory DepositionListApi(Dio dio) = _DepositionListApi;

  @GET("collections/v1/deposition") //TODO: add for deposition
  Future<DepositionListResponseModel> fetchUnBatchedPaymentsList();

  @POST("collections/v1/createPayInSlip") //TODO: add for createPayInSlip
  Future<CreatePayInSlipResponseModel> createPayInSlip(
      {@Body()
          required CreatePayInSlipRequestModel createPayInSlipRequestModel});
}
