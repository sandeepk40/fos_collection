import "package:network/repository/models/result.dart";

import "../../../../../../accounts/account_details/domain/entities/payment_history_entity.dart";

abstract class SmePaymentHistoryRepository {
  Future<Result<PaymentHistoryEntity>> fetchPaymentHistory(
      {required String hpaNumber,
      required String branchCode,
      String? mobileNo});
}
