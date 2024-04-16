import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../model/linked_loan_executive_response_model.dart";
import "../../model/linked_loan_response_model.dart";
part "linked_loan_executive_api.g.dart";

@RestApi()
abstract class LinkedLoanExecutiveApi {
  factory LinkedLoanExecutiveApi(Dio dio) = _LinkedLoanExecutiveApi;

  @GET("users/executive-details")
  Future<LinkedLoanExecutiveResponseModel> fetchLinkedLoans(@Query("clusterId") String clusterId);
}
