import "package:network/repository/models/result.dart";
import "../entities/payment_hpa_search_entity.dart";

abstract class PaymentRepository {
  Future<Result<PaymentHpaSearchEntity>> searchHpaNumber(
      {String? hpaNumber});

  Future<List<String>> getNEFTCodeMasterResponse(
      String searchString);
}
