import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../network/network_service.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../domain/repositories/error_receipt_repository.dart";
import "../../domain/repositories/rejected_receipts_repository.dart";
import "../datasource/remote/error_receipt_api.dart";
import "../datasource/remote/get_rejected_receipts_api.dart";
import "../model/error_receipt_response_model.dart";
import "../model/rejected_receipts_response_model.dart";

class RejectedReceiptsRepositoryImpl extends RejectedReceiptsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final RejectedReceiptsApi _rejectedReceiptsApi;

  RejectedReceiptsRepositoryImpl(
      {required this.networkInfo, RejectedReceiptsApi? rejectedReceiptsApi}) {
    _rejectedReceiptsApi = rejectedReceiptsApi ??
        RejectedReceiptsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<List<ReceiptDataEntity>>> fetchRejectedReceipts() async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      RejectedReceiptsResponseModel response =
          await _rejectedReceiptsApi.getRejectedReceipts();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(
              mapReceiptDataEntity(response.rejectedReceiptsData));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<ReceiptDataEntity> mapReceiptDataEntity(
      List<RejectedReceiptData>? rejectedReceiptData) {
    return rejectedReceiptData
            ?.map((e) => ReceiptDataEntity(
                accountType: e.accountType,
                receiptDate: e.receiptDate,
                customerName: e.customerName,
                branch: e.branch,
                receiptAmount: e.receiptAmount,
                receiptNo: e.receiptNo,
                hpaNo: e.loanAccountNumber,
                paymentMode: e.paymentMode?.isNotEmpty ?? false
                    ? e.paymentMode?.capitalizeWithLowercase()
                    : e.paymentMode))
            .toList() ??
        [];
  }
}
