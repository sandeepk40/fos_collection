import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../models/account_last_sync_response_model.dart";

part "account_last_sync_api.g.dart";

@RestApi()
abstract class AccountLastSyncApi {
  factory AccountLastSyncApi(Dio dio) = _AccountLastSyncApi;

  @GET("account/lastsynctime")
  Future<AccountLastSyncResponseModel> fetchAccountLastSyncDetails();
}
