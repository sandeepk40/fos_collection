import "package:network/repository/models/result.dart";
import "../../data/model/get_bank_details_request_model.dart";
import "../entities/select_bank_account_entity.dart";

abstract class GetBankDetailsRepository {
  Future<Result<SelectBankAccountListEntity>> fetchBankAccountDetailsData(GetBankDetailsRequestModel requestModel);
}
