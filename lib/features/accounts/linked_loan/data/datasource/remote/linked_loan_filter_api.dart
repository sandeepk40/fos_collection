import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";
import "../../model/linked_loan_filter_response_model.dart";
part "linked_loan_filter_api.g.dart";

@RestApi()
abstract class LinkedLoanFilterApi {
  factory LinkedLoanFilterApi(Dio dio) = _LinkedLoanFilterApi;

  @GET("account/linkedloansfilter")
  Future<LinkedLoanFiltersResponseModel> fetchLinkedLoansFilterData();
}
