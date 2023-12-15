import "../../data/model/account_details_request_model.dart";
import "../entities/account_details_entity.dart";
import "package:network/repository/models/result.dart";

abstract class AccountDetailsRepository {
  Future<Result<AccountDetailsEntity>> fetchAccountDetails(
      {AccountDetailsRequestModel? accountDetailsRequestModel});
}
