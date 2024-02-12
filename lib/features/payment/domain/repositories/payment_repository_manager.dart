import "package:database/master/tables/bank_master.dart";
import "package:network/repository/models/result.dart";
import "../../data/model/collect_payment_res_model.dart";
import "../entities/collect_payment_entity.dart";

abstract class PaymentRepositoryManager {
  Future<BankMasterDB?> getBankInBankMasterDb(String searchString);

  Future<Result<CollectPaymentResponseModel>> submitCollectPayment(
      CollectionPaymentEntity collectionPaymentEntity);
}
