import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../../../account_filter/data/model/allocated_accounts_filters_response_model.dart";
part "linked_loan_filter_api.g.dart";

@RestApi()
abstract class LinkedLoanFilterApi {
  factory LinkedLoanFilterApi(Dio dio) = _LinkedLoanFilterApi;

  @GET("account/linkedloansfilter")
  Future<AllocatedAccountsFiltersResponseModel> fetchLinkedLoansFilterData();
}