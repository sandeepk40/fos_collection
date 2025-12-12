import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../model/non_customer_visit_response_model.dart";

part "non_customer_visit_api.g.dart";

@RestApi()
abstract class NonCustomerVisitApi {
  factory NonCustomerVisitApi(Dio dio) = _NonCustomerVisitApi;

  @POST("non-customer-visit")
  Future<NonCustomerVisitResponseModel> getNonCustomerVisit({
    @Body() required Map<String, dynamic> requestValues,
  });
}
