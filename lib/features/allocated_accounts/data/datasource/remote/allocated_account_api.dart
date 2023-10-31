import "package:dio/dio.dart";
import "package:fos_collection/features/allocated_accounts/data/model/allocated_account_resp_model.dart";
import "package:retrofit/retrofit.dart";
part 'allocated_account_api.g.dart';

@RestApi()
abstract class AllocatedAccountApi {
  factory AllocatedAccountApi(Dio dio) = _AllocatedAccountApi;

  @GET("collections/v1/account/allocatedaccounts")
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts({
    @Query('allocationUser') String? allocationUser,
    @Query('lastSynchDate') DateTime? lastSyncDate,
    @Query('pageNumber') int? pageNumber,
    @Query('pageSize') int? pageSize,
    @Query('collectionStatus') String? collectionStatus,
    @Query('ageing') String? ageing,
    @Query('rollRate') String? rollRate,
    @Query('actions') String? actions,
    @Query('frequencyOfPayments') String? frequencyOfPayments,
    @Query('sortBy') String? sortBy,
    @Query('sortOrder') String? sortOrder,
    @Query('searchText') String? searchText
  });
}