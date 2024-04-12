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
  Future<Result<ReceiptDataEntity>> reportErrorReceipt(String receiptNo) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      ReportErrReceiptResponseModel response =
          await _reportErrReceiptApi.reportErrReceiptService(
              reportErrRequestModel:
                  ReportErrRequestModel(receiptNo: receiptNo));
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(ReceiptDataEntity(
              receiptNo: response.receiptData?.receiptNo,
              accountType: response.receiptData?.accountType,
              branch: response.receiptData?.branch,
              customerName: response.receiptData?.customerName,
              errorReportedDate: response.receiptData?.errorReportedDate,
              hasError: response.receiptData?.hasError,
              hpaNo: response.receiptData?.hpaNo,
              receiptAmount: response.receiptData?.receiptAmount,
              receiptDate: response.receiptData?.receiptDate,
              paymentMode: response.receiptData?.paymentMode));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
