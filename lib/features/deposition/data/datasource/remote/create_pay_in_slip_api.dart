import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/create_pay_in_slip_request_model.dart";
import "../../model/create_pay_in_slip_response_model.dart";
import "../../model/deposition_list_response_model.dart";
part "create_pay_in_slip_api.g.dart";

@RestApi()
abstract class CreatePayInSlipApi {
  factory CreatePayInSlipApi(Dio dio) = _CreatePayInSlipApi;

  @POST("collections/v1/payinslip/create")
  Future<CreatePayInSlipResponseModel> createPayInSlip(
      {@Body()
          required CreatePayInSlipRequestModel createPayInSlipRequestModel});
}
