import "../../data/model/record_print_response_model.dart";
import "../entities/payment_history_entity.dart";
import "package:network/repository/models/result.dart";

abstract class PaymentHistoryRepository {
  Future<Result<PaymentHistoryEntity>> fetchPaymentHistory(
      {required String hpaNumber, required String branchCode});

  Future<Result<RecordPrintResponseModel>> paymentRecordReceipt(
      {required Map<String, dynamic> paymentRecordReceiptDetails});
}
