import "package:network/repository/models/result.dart";
import "../../data/model/collect_payment_res_model.dart";
import "../entities/collect_payment_entity.dart";
import "../entities/payment_hpa_search_entity.dart";

abstract class PaymentRepository {
  Future<String> getBankNameMasterResponse(String searchString);

  Future<String> getBranchNameMasterResponse(String searchString);

  Future<Result<CollectPaymentResponseModel>> submitCollectPayment(
      CollectionPaymentEntity collectionPaymentEntity);
}
