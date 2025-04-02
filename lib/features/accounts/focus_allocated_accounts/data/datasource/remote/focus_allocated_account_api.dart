import "package:dio/dio.dart";
import "package:fos_collection/features/common/account/data/model/allocated_account_resp_model.dart";
import "../../../../../../core/constants/app_strings.dart";
import "package:retrofit/retrofit.dart";
part "focus_allocated_account_api.g.dart";

@RestApi()
abstract class FocusAllocatedAccountApi {
  factory FocusAllocatedAccountApi(Dio dio) = _FocusAllocatedAccountApi;

  @GET("account/focused-allocated-accounts")
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    @Query("lastSynchDate") DateTime? lastSyncDate,
    @Query("pageNumber") int? pageNumber,
    @Query("pageSize") int? pageSize,
    @Query("collectionStatus") String? collectionStatus,
    @Query("ageing") String? ageing,
    @Query(kMapKeyFilterByFEAPI) String? filterByFE,
    @Query("rollRate") String? rollRate,
    @Query("focusFlag") String? focusFlag,
    @Query("actions") String? actions,
    @Query("frequencyOfPayments") String? frequencyOfPayments,
    @Query("riskRating") String? riskRating,
    @Query("sortBy") String? sortBy,
    @Query("sortOrder") String? sortOrder,
    @Query("calendarDate") String? calendarDate,
    @Query("searchText") String? searchText,
    @Query("globalSearch") bool? globalSearch,
    @Query(kMapKeySupervisorReferred) String? supervisorReferred,
    @Query(kIsStage3contract) bool? isStage3contract,
    @Query(kIsAgeing1FF) bool? isAgeing1FF,
    @Query(kIsAgeing2FF) bool? isAgeing2FF,
    @Query(kIsAgeing3FF) bool? isAgeing3FF,
    @Query(kIsAgeing412FF) bool? isAgeing412FF,
    @Query(kIsLastCurrentMonthUnpaid) bool? isLastCurrentMonthUnpaid,
    @Query("status") String? repoStock,
    @Query("feSapCode") String? userDateId,
    @Query(kIs3BrokenPTP) bool? is3BrokenPTP,
  });
}
