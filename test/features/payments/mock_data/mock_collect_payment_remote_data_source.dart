import "dart:convert";

import "package:fos_collection/features/payment/data/datasource/remote/collect_payment_api.dart";
import "package:fos_collection/features/payment/data/model/collect_payment_res_model.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_entity.dart";
import "package:mocktail/mocktail.dart";

final collectPaymentSubmitResponse =
    json.decode('''{"status":"success","data":{"message":"success"}}''');

class MockCollectPaymentApi extends Mock implements CollectPaymentApi {
  @override
  Future<CollectPaymentResponseModel> submitCollectPayment(
      CollectionPaymentEntity collectionPaymentEntity) async {
    final value =
        CollectPaymentResponseModel.fromJson(collectPaymentSubmitResponse);
    return Future.value(value);
  }
}
