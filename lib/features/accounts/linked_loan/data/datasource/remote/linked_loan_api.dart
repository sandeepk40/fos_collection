import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../model/linked_loan_response_model.dart";
part "linked_loan_api.g.dart";

@RestApi()
abstract class LinkedLoanApi {
  factory LinkedLoanApi(Dio dio) = _LinkedLoanApi;

  @GET("account/get-linked-loan-details")
  Future<LinkedLoanResponseModel> fetchLinkedLoans(
    @Query("clusterId") String clusterId,
    @Query("hpaNo") String hpaNumber,
  );
}
