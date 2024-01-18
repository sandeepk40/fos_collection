import "dart:convert";
import "package:dio/dio.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/ptp_mom_master_data_api.dart";
import "package:fos_collection/features/payment/data/datasource/remote/collect_payment_api.dart";
import "package:fos_collection/features/payment/data/model/collect_payment_res_model.dart";
import "package:fos_collection/features/payment/data/model/receipt_number_res_model.dart";
import "package:mocktail/mocktail.dart";
import "package:retrofit/dio.dart";

final collectPaymentSubmitResponse =
    json.decode('''{"status":"success","data":{"receiptNumbers":{
    "AUTOFIN":["123354"],
    "FINNONE":["645654"]
    }}}''');

final receiptNumberResponse =
    json.decode('''{"status":"success","data":{"message":"success"}}''');

class MockCollectPaymentApi extends Mock implements CollectPaymentApi {
  @override
  Future<HttpResponse<CollectPaymentResponseModel>> submitPayment(
      {required int? idempotencyId,
      required Map<String, dynamic> requestValues}) async {
    final value =
        CollectPaymentResponseModel.fromJson(collectPaymentSubmitResponse);
    return Future.value(HttpResponse(
      value,
      Response(requestOptions: RequestOptions()),
    ));
  }
}

class MockPTPMOMMasterDataApi extends Mock implements PTPMOMMasterDataApi {
  @override
  Future<ReceiptNumberResponseModel> getReceiptNumbers({String? accountType}) {
    final value = ReceiptNumberResponseModel.fromJson(receiptNumberResponse);
    return Future.value(value);
  }
}
