import "package:network/repository/models/result.dart";

abstract class RecordPaymentPrintRepository {
  Future<Result<bool>> paymentRecordReceipt(
      {required Map<String, dynamic> paymentRecordReceiptDetails});
}
