import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../../network/network_service.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../domain/repositories/error_receipt_repository.dart";
import "../datasource/remote/error_receipt_api.dart";
import "../model/error_receipt_response_model.dart";

class ErrorReceiptRepositoryImpl extends ErrorReceiptRepository {
  final NetworkConnectivityInfo networkInfo;
  late final ErrorReceiptApi _errorReceiptApi;

  ErrorReceiptRepositoryImpl(
      {required this.networkInfo, ErrorReceiptApi? errorReceiptApi}) {
    _errorReceiptApi =
        errorReceiptApi ?? ErrorReceiptApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<ReceiptDataEntity>> fetchErrorReceiptDetails() async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      ErrorReceiptResponseModel response =
          await _errorReceiptApi.getErrorReceiptDetails();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(
              mapReceiptDataEntity(response.errorReceiptData));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  ReceiptDataEntity mapReceiptDataEntity(ErrorReceiptData? errorReceiptData) {
    return ReceiptDataEntity(
        accountType: errorReceiptData?.accountType,
        receiptDate: (errorReceiptData?.receiptDate != null &&
                errorReceiptData!.receiptDate!.isNotEmpty)
            ? DateTimeHelper.changeDateFormatPaymentHistory(
                errorReceiptData.receiptDate!)
            : "",
        customerName: errorReceiptData?.customerName,
        branch: errorReceiptData?.branch,
        receiptAmount: errorReceiptData?.receiptAmount,
        receiptNo: errorReceiptData?.receiptNo,
        hpaNo: errorReceiptData?.hpaNo,
        paymentMode: errorReceiptData?.paymentMode?.isNotEmpty ?? false
            ? errorReceiptData!.paymentMode?.capitalizeWithLowercase()
            : errorReceiptData?.paymentMode);
  }
}
