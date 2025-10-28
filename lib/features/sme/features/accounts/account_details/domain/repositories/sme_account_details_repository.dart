import "../../../../../../accounts/account_details/domain/entities/account_details_entity.dart";
import "../../data/model/sme_account_details_request_model.dart";
import "package:network/repository/models/result.dart";

abstract class SmeAccountDetailsRepository {
  Future<Result<AccountDetailsEntity>> fetchAccountDetails(
      {SmeAccountDetailsRequestModel? accountDetailsRequestModel});
}
