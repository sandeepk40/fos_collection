import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../../../../../../../core/constants/app_strings.dart";
import "../../model/sme_allocated_account_resp_model.dart";

part "sme_allocated_account_api.g.dart";

@RestApi()
abstract class SmeAllocatedAccountApi {
  factory SmeAllocatedAccountApi(Dio dio) = _SmeAllocatedAccountApi;

  @GET("sme/allocatedaccounts")
  Future<SmeAllocatedAccountRespModel> fetchAllocatedAccounts({
    @Query("pageNumber") int? pageNumber,
    @Query("pageSize") int? pageSize,
    @Query("sortBy") String? sortBy,
    @Query("searchText") String? searchText,
    @Query("allocatedUser") String? userDateId,
  });
}
