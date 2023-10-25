import "package:dio/dio.dart";
import "package:fos_collection/features/allocated_accounts/data/model/allocated_account_resp_model.dart";
import "package:retrofit/retrofit.dart";

import "package:fos_collection/features/allocated_accountsync/data/models/allocated_account_offline_resp.dart";

part 'allocated_account_api.g.dart';

@RestApi()
abstract class AllocatedAccountApi {

  factory AllocatedAccountApi(Dio dio) = _AllocatedAccountApi;

  @GET("account/allocatedAccounts")
  Future<AllocatedAccountRespModel> fetchAllocatedAccounts();
}