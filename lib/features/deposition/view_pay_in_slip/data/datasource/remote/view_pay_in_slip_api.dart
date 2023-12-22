import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/view_pay_in_slip_resp_model.dart";
part "view_pay_in_slip_api.g.dart";

@RestApi()
abstract class ViewPayInSlipApi {
  factory ViewPayInSlipApi(Dio dio) = _ViewPayInSlipApi;

  @GET("payment/payinslips")
  Future<ViewPayInSlipRespModel> fetchViewPayInSlips();
}
