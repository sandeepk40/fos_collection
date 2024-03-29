import "package:network/repository/models/result.dart";
import "../entities/verify_account_status_request_entity.dart";
import "../entities/verify_account_status_response_entity.dart";

abstract class PennyDropRepository {
  Future<Result<VerifyBankAccountStatusResponseEntity>> verifyBankAccountStatus(
      {required VerifyAccountStatusRequestEntity requestEntity});
}
