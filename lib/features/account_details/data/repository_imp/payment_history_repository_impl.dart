import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/payment_history_api.dart";
import "package:fos_collection/features/account_details/data/model/payment_history_response_model.dart";
import "package:fos_collection/features/account_details/domain/repositories/payment_history_repository.dart";
import "package:fos_collection/network/network_service.dart";
import "package:network/utils/connectivity_info.dart";

import "../../domain/entities/payment_history_entity.dart";
import "package:network/repository/models/result.dart";

class PaymentHistoryRepositoryImpl extends PaymentHistoryRepository {
  final NetworkConnectivityInfo networkInfo;
  late final PaymentHistoryApi _paymentHistoryApi;

  PaymentHistoryRepositoryImpl(
      {required this.networkInfo,
      required PaymentHistoryApi paymentHistoryApi}) {
    _paymentHistoryApi =
        paymentHistoryApi ?? PaymentHistoryApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<PaymentHistoryEntity>> fetchPaymentHistory(
      {String? hpaNumber}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.success(PaymentHistoryEntity());
    }
    try {
      PaymentHistoryResponseModel response = await _paymentHistoryApi
          .fetchPaymentHistory(hpaNumber: hpaNumber ?? "");

      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapPaymentHistoryEntity(
              response.paymentHistoryData?.first ?? PaymentHistoryData()));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  PaymentHistoryEntity mapPaymentHistoryEntity(
      PaymentHistoryData paymentHistoryData) {
    return PaymentHistoryEntity(
        lastReceiptIssuedMobileNo:
            paymentHistoryData.paymentHistory?.first.mobileNo,
        currentNACHMandateStatus:
            (paymentHistoryData.currentNACHMandateStatus ?? false)
                ? kActive
                : kInActive,
        payments: paymentHistoryData.paymentHistory
            ?.map((e) => PaymentHistoryItemEntity(
                receiptNo: e.receiptNo,
                paymentDate: e.paymentDate,
                paymentMode: e.paymentMode,
                amount: e.amount,
                mobileNo: e.mobileNo))
            .toList());
  }
}
