import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/create_pay_in_slip_entity.dart";
import "../../domain/entities/deposition_unbatched_payment_entity.dart";
import "../../domain/repositories/deposition_list_repository.dart";
import "../datasource/remote/deposition_list_api.dart";
import "../model/create_pay_in_slip_request_model.dart";
import "../model/create_pay_in_slip_response_model.dart";
import "../model/deposition_list_response_model.dart";

class DepositionRepositoryImpl extends DepositionUnBatchedPaymentRepository {
  final NetworkConnectivityInfo networkInfo;
  late final DepositionListApi _depositionListApi;

  DepositionRepositoryImpl(
      {required this.networkInfo, DepositionListApi? depositionListApi}) {
    _depositionListApi =
        depositionListApi ?? DepositionListApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<DepositionUnBatchedPaymentEntity>>
      fetchUnBatchedPayments() async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      DepositionListResponseModel response =
          await _depositionListApi.fetchUnBatchedPaymentsList();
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

  DepositionUnBatchedPaymentEntity mapDepositionListEntity(
      DepositionListData? depositionListData) {
    return DepositionUnBatchedPaymentEntity(
      selectedFilterType: DepositionChipFilterType.cash,
      cashListDetails: depositionListData?.cashList != null
          ? UnBatchedPaymentTypeEntity(
              paymentTypeList: depositionListData?.cashList
                  ?.map((e) => ReceiptDataEntity(
                      receiptNo: e.receiptNo,
                      branch: e.branch,
                      hpaNo: e.hpaNo,
                      customerName: e.customerName,
                      receiptAmount: e.receiptAmount,
                      accountType: e.accountType,
                      receiptDate: e.receiptDate))
                  .toList(),
              totalAmount: depositionListData?.totalCashAmount,
              totalReceipts: depositionListData?.totalCashReceipts)
          : null,
      dDListDetails: depositionListData?.DDList != null
          ? UnBatchedPaymentTypeEntity(
              paymentTypeList: depositionListData?.DDList
                  ?.map(
                    (e) => ReceiptDataEntity(
                        receiptNo: e.receiptNo,
                        branch: e.branch,
                        hpaNo: e.hpaNo,
                        customerName: e.customerName,
                        receiptAmount: e.receiptAmount,
                        accountType: e.accountType,
                        receiptDate: e.receiptDate),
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
                    ),
                  )
                  .toList(),
              totalAmount: depositionListData?.totalChequeAmount,
              totalReceipts: depositionListData?.totalChequeReceipts)
          : null,
    );
  }

  @override
  Future<Result<CreatePayInSlipEntity>> createPayInSlip(
      CreatePayInSlipRequestModel createPayInSlipRequestModel) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      CreatePayInSlipResponseModel response =
          await _depositionListApi.createPayInSlip(
              createPayInSlipRequestModel: createPayInSlipRequestModel);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(CreatePayInSlipEntity(
              status: response.status, message: response.data.message ?? ""));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
