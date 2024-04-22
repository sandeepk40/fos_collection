import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../domain/repositories/report_error_receipt_repository.dart";
import "../datasource/remote/report_error_receipt_api.dart";
import "../model/report_error_receipt_response_model.dart";
import "../model/report_error_request_model.dart";

class ReportErrReceiptRepositoryImpl extends ReportErrReceiptRepository {
  final NetworkConnectivityInfo networkInfo;
  late final ReportErrReceiptApi _reportErrReceiptApi;

  ReportErrReceiptRepositoryImpl(
      {required this.networkInfo, ReportErrReceiptApi? reportErrReceiptApi}) {
    _reportErrReceiptApi = reportErrReceiptApi ??
        ReportErrReceiptApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<List<ReceiptDataEntity>>> reportErrorReceipt(
      List<String> receiptNos) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      ReportErrReceiptResponseModel response =
          await _reportErrReceiptApi.reportErrReceiptService(
              reportErrRequestModel:
                  ReportErrRequestModel(receiptNo: receiptNos));
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapReceiptDataEntity(response.receiptData));

        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<ReceiptDataEntity> mapReceiptDataEntity(
      List<ReceiptData>? rejectedReceiptData) {
    return rejectedReceiptData
            ?.map((e) => ReceiptDataEntity(
                receiptNo: e.receiptNo,
                accountType: e.accountType,
                branch: e.branch,
                customerName: e.customerName,
                errorReportedDate: e.errorReportedDate,
                hasError: e.hasError,
                hpaNo: e.hpaNo,
                receiptAmount: e.receiptAmount,
                receiptDate: e.receiptDate,
                paymentMode: e.paymentMode))
            .toList() ??
        [];
  }
}
