import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/payment_history_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/resend_receipt_repository.dart";
import "../datasource/remote/resend_receipt_api.dart";
import "../model/resend_receipt_request_model.dart";
import "../model/resend_receipt_response_model.dart";

class ResendReceiptRepositoryImpl extends ResendReceiptRepository {
  final NetworkConnectivityInfo networkInfo;
  late final ResendReceiptApi _resendReceiptApi;
  ResendReceiptRepositoryImpl({
    required this.networkInfo,
    required ResendReceiptApi? resendReceiptApi,
  }) {
    _resendReceiptApi =
        resendReceiptApi ?? ResendReceiptApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<bool>> resendReceipt(
      {String? hpaNumber,
      String? receiptEmail,
      String? clusterId,
      PaymentHistoryItemEntity? paymentItemEntity}) async {
    if (!await networkInfo.isInternetAvailable()) {
      return Result.failure(ErrorResponse(kFail, []));
    }
    try {
      ResendReceiptResponseModel response =
          await _resendReceiptApi.resendReceipt(
              requestValues: ResendReceiptRequestMapper.toJson(
                  paymentItemEntity, hpaNumber, receiptEmail, clusterId));
      switch (checkResponseStatus(response.status.toLowerCase())) {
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
