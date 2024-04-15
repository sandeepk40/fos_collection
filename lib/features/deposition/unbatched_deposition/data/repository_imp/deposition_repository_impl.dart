import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/unbatched_payment_entity.dart";
import "../../domain/repositories/deposition_list_repository.dart";
import "../datasource/remote/unbatched_deposition_api.dart";
import "../model/deposition_response_model.dart";

class DepositionRepositoryImpl extends DepositionUnBatchedPaymentRepository {
  final NetworkConnectivityInfo networkInfo;
  late final UnBatchedDepositionApi _unBatchedDepositionApi;

  DepositionRepositoryImpl(
      {required this.networkInfo,
      UnBatchedDepositionApi? unBatchedDepositionApi}) {
    _unBatchedDepositionApi = unBatchedDepositionApi ??
        UnBatchedDepositionApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<UnBatchedPaymentEntity>> fetchUnBatchedPayments() async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      DepositionResponseModel response =
          await _unBatchedDepositionApi.fetchUnBatchedPaymentsList();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(
              mapDepositionListEntity(response.depositionListData));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  UnBatchedPaymentEntity mapDepositionListEntity(
      DepositionListData? depositionListData) {
    return UnBatchedPaymentEntity(
      selectedFilterType: DepositionChipFilterType.cash,
      cashListDetails: depositionListData?.cashOnlineList != null
          ? UnBatchedPaymentTypeEntity(
              paymentTypeList: depositionListData?.cashOnlineList
                  ?.map((e) => ReceiptDataEntity(
                      receiptNo: e.receiptNo,
                      branch: e.branch,
                      hpaNo: e.hpaNo,
                      customerName: e.customerName,
                      receiptAmount: e.receiptAmount,
                      accountType: e.accountType,
                      receiptDate: e.receiptDate,
                      errorReportedDate: e.errorReportedDate,
                      hasError: e.hasError))
                  .toList(),
              totalAmount: depositionListData?.totalOnlineCashAmount,
              totalReceipts: depositionListData?.totalOnlineCashReceipts)
          : null,
      cashOfflineListDetails: depositionListData?.cashOfflineList != null
          ? UnBatchedPaymentTypeEntity(
              paymentTypeList: depositionListData?.cashOfflineList
                  ?.map((e) => ReceiptDataEntity(
                      receiptNo: e.receiptNo,
                      branch: e.branch,
                      hpaNo: e.hpaNo,
                      customerName: e.customerName,
                      receiptAmount: e.receiptAmount,
                      accountType: e.accountType,
                      receiptDate: e.receiptDate,
                      errorReportedDate: e.errorReportedDate,
                      hasError: e.hasError))
                  .toList(),
              totalAmount: depositionListData?.totalOfflineCashAmount,
              totalReceipts: depositionListData?.totalOfflineCashReceipts)
          : null,
      dDListDetails: depositionListData?.dDList != null
          ? UnBatchedPaymentTypeEntity(
              paymentTypeList: depositionListData?.dDList
                  ?.map(
                    (e) => ReceiptDataEntity(
                        receiptNo: e.receiptNo,
                        branch: e.branch,
                        hpaNo: e.hpaNo,
                        customerName: e.customerName,
                        receiptAmount: e.receiptAmount,
                        accountType: e.accountType,
                        receiptDate: e.receiptDate,
                        errorReportedDate: e.errorReportedDate,
                        hasError: e.hasError),
                  )
                  .toList(),
              totalAmount: depositionListData?.totalDDAmount,
              totalReceipts: depositionListData?.totalDDReceipts)
          : null,
      chequeListDetails: depositionListData?.chequeList != null
          ? UnBatchedPaymentTypeEntity(
              paymentTypeList: depositionListData?.chequeList
                  ?.map(
                    (e) => ReceiptDataEntity(
                        receiptNo: e.receiptNo,
                        branch: e.branch,
                        hpaNo: e.hpaNo,
                        customerName: e.customerName,
                        receiptAmount: e.receiptAmount,
                        receiptDate: e.receiptDate,
                        accountType: e.accountType,
                        errorReportedDate: e.errorReportedDate,
                        hasError: e.hasError),
                  )
                  .toList(),
              totalAmount: depositionListData?.totalChequeAmount,
              totalReceipts: depositionListData?.totalChequeReceipts)
          : null,
    );
  }
}
