import "package:dio/dio.dart";
import "../../model/allocated_account_resp_model.dart";
import "package:retrofit/retrofit.dart";
part "allocated_account_api.g.dart";

@RestApi()
abstract class AllocatedAccountApi {
  factory AllocatedAccountApi(Dio dio) = _AllocatedAccountApi;

  @GET("account/allocatedaccounts")
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts(
      {@Query("lastSynchDate") DateTime? lastSyncDate,
      @Query("pageNumber") int? pageNumber,
      @Query("pageSize") int? pageSize,
      @Query("collectionStatus") String? collectionStatus,
      @Query("ageing") String? ageing,
      @Query("rollRate") String? rollRate,
      @Query("actions") String? actions,
      @Query("frequencyOfPayments") String? frequencyOfPayments,
      @Query("riskRating") String? riskRating,
      @Query("sortBy") String? sortBy,
      @Query("sortOrder") String? sortOrder,
      @Query("calendarDate") String? calendarDate,
      @Query("searchText") String? searchText,
      @Query("globalSearch") bool? globalSearch});
}
