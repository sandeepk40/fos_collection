import "package:network/repository/models/result.dart";
import "../../data/model/update_receipt_status_request_model.dart";
import "../entities/update_receipts_status_entity.dart";

abstract class UpdateReceiptStatusRepository {
  Future<Result<UpdateReceiptsStatusEntity>> updateReceiptsStatus(
      UpdateReceiptStatusRequestModel updateReceiptStatusRequestModel);
}
