import "../../../../../network/network_service.dart";
import "../../domain/repositories/record_payment_print_repository.dart";
import "../datasource/remote/record_payment_print_api.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";

import "../model/record_print_request_model.dart";

class RecordPaymentPrintRepositoryImpl extends RecordPaymentPrintRepository {
  final NetworkConnectivityInfo networkInfo;
  late final RecordPrintApi _recordPrintApi;
  RecordPaymentPrintRepositoryImpl(
      {required this.networkInfo, required RecordPrintApi? recordPrintApi}) {
    _recordPrintApi =
        recordPrintApi ?? RecordPrintApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<bool>> paymentRecordReceipt(
      {required RecordPrintRequestModel recordPrintRequestModel}) async {
    try {
      var response = await _recordPrintApi.recordPrint(
          recordPrintRequestModel: recordPrintRequestModel);
      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          return Result.success(true);
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
