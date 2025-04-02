import "../../data/model/account_details_request_model.dart";
import "../entities/account_details_entity.dart";
import "package:network/repository/models/result.dart";

import "../entities/vehicle_location_entity.dart";

abstract class AccountDetailsRepository {
  Future<Result<AccountDetailsEntity>> fetchAccountDetails(
      {AccountDetailsRequestModel? accountDetailsRequestModel});

  Future<Result<VehicleLocationEntity>> fetchVehicleLocationHistory(
      {String? hpaNumber});
}
