import "package:dio/dio.dart";
import "../../model/account_details_response_model.dart";
import "package:retrofit/retrofit.dart";

import "../../model/vehicle_location_history_response_model.dart";
part "account_details_api.g.dart";

@RestApi()
abstract class AccountDetailsApi {
  factory AccountDetailsApi(Dio dio) = _AccountDetailsApi;

  @GET("account/accountdetails")
  Future<AccountDetailsResponseModel> fetchAccountDetails({
    @Query("hpaNo") String? hpaNumber,
  });

  @GET("disposition/vehicle-location-history")
  Future<VehicleLocationHistoryResponseModel> fetchVehicleLocationHistory({
    @Query("hpaNo") String? hpaNumber,
  });
}
