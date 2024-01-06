import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/network_helper.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/undeposited_payments_entity.dart";
import "../../domain/repositories/undeposited_payments_repository.dart";
import "../datasource/remote/undeposited_payments_api.dart";
import "../model/undeposited_payments_response_model.dart";

class UnDepositedPaymentsRepositoryImpl extends UnDepositedPaymentsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final UnDepositedPaymentsApi _unDepositedPaymentsApi;

  UnDepositedPaymentsRepositoryImpl(
      {required this.networkInfo,
      UnDepositedPaymentsApi? unDepositedPaymentsApi}) {
    _unDepositedPaymentsApi = unDepositedPaymentsApi ??
        UnDepositedPaymentsApi(CollectionNetworkClient().dio);
    //UnDepositedPaymentsApi(DioHelper.getDioClientMockoon());
  }
  @override
  Future<Result<List<UnDepositedPaymentsEntity>>>
      fetchUnDepositedPayments() async {
    if (await networkInfo.isConnected() == false) {
      //TODO: for offline implementation
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      UnDepositedPaymentsResponseModel response =
          await _unDepositedPaymentsApi.getUnDepositedPayments();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapUnDepositedPaymentsEntity(response.data));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<UnDepositedPaymentsEntity> mapUnDepositedPaymentsEntity(
      UnDepositedPaymentsResponseData? unDepositedPaymentsResponseData) {
    return unDepositedPaymentsResponseData?.unDepositedPaymentsList
            ?.map((e) => UnDepositedPaymentsEntity(
                hpaNo: e.hpaNo,
                totalAmount: e.totalAmount,
                paymentMode: e.paymentMode,
                receiptNo: e.receiptNo,
                receiptAmount: e.receiptAmount,
                receiptDate: e.receiptDate,
                batchStatus: e.batchStatus,
                handOverStatus: e.handOverStatus))
            .toList() ??
        [];
  }
}
