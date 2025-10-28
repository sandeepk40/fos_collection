import "dart:convert";

import "package:network/endpoints/common/error_response.dart";

import "../../../../../../../network/network_service.dart";
import "../../../../../../accounts/account_details/domain/entities/payment_history_entity.dart";
import "../../domain/repositories/sme_payment_history_repository.dart";
import "../datasource/remote/sme_payment_history_api.dart";
import "../model/sme_payment_history_response_model.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";

class SmePaymentHistoryRepositoryImpl extends SmePaymentHistoryRepository {
  final NetworkConnectivityInfo networkInfo;
  late final SmePaymentHistoryApi _paymentHistoryApi;
  SmePaymentHistoryRepositoryImpl({
    required this.networkInfo,
    required SmePaymentHistoryApi? paymentHistoryApi,
  }) {
    _paymentHistoryApi = paymentHistoryApi ??
        SmePaymentHistoryApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<PaymentHistoryEntity>> fetchPaymentHistory(
      {String? hpaNumber, String? branchCode, String? mobileNo}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", []));
    }
    try {
      SmePaymentHistoryResponseModel response =
          await _paymentHistoryApi.fetchPaymentHistory(
        hpaNumber: hpaNumber ?? "",
      );

      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(
              _mapPaymentHistoryEntity(response.paymentHistoryData, mobileNo));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  PaymentHistoryEntity _mapPaymentHistoryEntity(
      PaymentHistoryData paymentHistoryData, String? mobileNo) {
    return PaymentHistoryEntity(
      payments: paymentHistoryData.paymentHistory
          ?.map((e) => PaymentHistoryItemEntity(
                paymentId: e.paymentId,
                paymentDate: e.paymentDate,
                refundAmount: e.refundAmount.toString(),
                amount: e.amount,
                mobileNo: mobileNo,
              ))
          .toList(),
      hpaNo: paymentHistoryData.hpaNo,
    );
  }
}
