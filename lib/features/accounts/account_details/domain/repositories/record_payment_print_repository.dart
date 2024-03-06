import "package:network/repository/models/result.dart";
import "../../data/model/record_print_request_model.dart";

abstract class RecordPaymentPrintRepository {
  Future<Result<bool>> paymentRecordReceipt(
      {required RecordPrintRequestModel recordPrintRequestModel});
}
