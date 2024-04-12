import "package:network/endpoints/common/error_response.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../datasource/remote/get_error_receipts_api.dart";
import "../../../../../network/network_service.dart";
import "package:network/utils/connectivity_info.dart";

import "../../domain/entities/error_receipts_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/get_error_receipts_repository.dart";
import "../model/get_error_receipts_response_model.dart";

class GetErrorReceiptsRepositoryImpl extends GetErrorReceiptsRepository {
  late final NetworkConnectivityInfo _networkInfo;
  late final GetErrorReceiptsApi _getErrorReceiptsApi;
  GetErrorReceiptsRepositoryImpl(
      {NetworkConnectivityInfo? networkInfo,
      GetErrorReceiptsApi? getErrorReceiptsApi}) {
    _getErrorReceiptsApi = getErrorReceiptsApi ??
        GetErrorReceiptsApi(CollectionNetworkClient().dio);
    _networkInfo = networkInfo ?? NetworkConnectivityInfo();
  }

  @override
  Future<Result<ErrorReceiptsEntity>> getErrorReceipts() async {
    if (await _networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      GetErrorReceiptsResponseModel response =
          await _getErrorReceiptsApi.getErrorReceiptsService();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(
            ErrorReceiptsEntity(
              cashErrReceipts: response.data?.cashList
                  ?.map((e) => ReceiptDataEntity(
                        accountType: e.accountType,
                        receiptDate: e.receiptDate,
                        customerName: e.customerName,
                        branch: e.branch,
                        receiptAmount: e.receiptAmount,
                        receiptNo: e.receiptNo,
                        hpaNo: e.hpaNo,
                      ))
                  .toList(),
              ddErrReceipts: response.data?.ddList
                  ?.map((e) => ReceiptDataEntity(
                        accountType: e.accountType,
                        receiptDate: e.receiptDate,
                        customerName: e.customerName,
                        branch: e.branch,
                        receiptAmount: e.receiptAmount,
                        receiptNo: e.receiptNo,
                        hpaNo: e.hpaNo,
                      ))
                  .toList(),
              chequeErrReceipts: response.data?.chequeList
                  ?.map((e) => ReceiptDataEntity(
                        accountType: e.accountType,
                        receiptDate: e.receiptDate,
                        customerName: e.customerName,
                        branch: e.branch,
                        receiptAmount: e.receiptAmount,
                        receiptNo: e.receiptNo,
                        hpaNo: e.hpaNo,
                      ))
                  .toList(),
            ),
          );
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
