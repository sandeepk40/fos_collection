import "package:network/repository/models/result.dart";

import "../entities/emandate_entity.dart";

abstract class AchMandatoryRepository {
  Future<Result<EMandateEntity>> getEMandateStatus(String mobileNumber,
      String loanAccountNumber, String requestType, String bankAccountNumber);
}
