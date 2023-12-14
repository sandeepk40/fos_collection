import "package:database/master/master_database_connector.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../../../account_details/data/datasource/remote/account_details_api.dart";
import "package:network/repository/models/result.dart";
import "../../../record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "../../domain/entities/collect_payment_entity.dart";
import "../../domain/entities/payment_hpa_search_entity.dart";
import "../../domain/repositories/payment_repository.dart";
import "../datasource/remote/collect_payment_api.dart";
import "../model/collect_payment_req_model.dart";
import "../model/collect_payment_res_model.dart";
import "../model/receipt_number_res_model.dart";

class PaymentRepositoryImpl extends PaymentRepository {
  final NetworkConnectivityInfo networkInfo;
  late RecordPtpApi _recordPtpApi;
  late CollectPaymentApi _paymentApi;
  late AccountDetailsApi _accountDetailsApi;
  late MasterDatabaseConnector _masterDatabaseConnector;

  PaymentRepositoryImpl({
    required this.networkInfo,
    RecordPtpApi? recordPtpApi,
    CollectPaymentApi? paymentApi,
    AccountDetailsApi? accountDetailsApi,
    MasterDatabaseConnector? masterDatabaseConnector,
  }) {
    _recordPtpApi = recordPtpApi ?? RecordPtpApi(CollectionNetworkClient().dio);
    _paymentApi = paymentApi ?? CollectPaymentApi(DioHelper.getDioClient());
    //DioHelper.getDioClient() // CollectionNetworkClient().dio
    _accountDetailsApi =
        accountDetailsApi ?? AccountDetailsApi(CollectionNetworkClient().dio);
    _masterDatabaseConnector = masterDatabaseConnector ??
        MasterDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
  }

  Future<Result<CollectPaymentResponseModel>> collectPayment(
      {required CollectionPaymentEntity? collectPaymentEntity}) async {
    if (collectPaymentEntity == null) {
      return Result.failure(ErrorResponse("", [kPtpFailure]));
    }
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      int? idempotentId;
      RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
          await _recordPtpApi.createRecordPtpUniqueIdempotentId(
              requestType: "disposition");
      switch (checkResponseStatus(
          idempotentIdResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          idempotentId = idempotentIdResponseModel.data?.idempotenetId ?? 0;
          break;
        case APIStatus.failure:
          return Result.failure(idempotentIdResponseModel.errorResponse);
      }

      CollectPaymentResponseModel response = await _paymentApi.submitPayment(
          idempotencyId: idempotentId,
          requestValues:
              (CollectPaymentRequestMapper.toJson(collectPaymentEntity)));
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          List<String> messages = [];
          messages.add(response.data?.message ?? "");
          ErrorResponse errorResponse = ErrorResponse("", messages);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<PaymentHpaSearchEntity>> searchHpaNumber(
      {String? hpaNumber}) async {
    // if (await networkInfo.isConnected() == false) {
    //   return Result.failure(ErrorResponse("", [noInternetConnection]));
    // }
    // try {
    //   AccountDetailsResponseModel response = await _accountDetailsApi
    //       .fetchAccountDetails(hpaNumber: hpaNumber ?? "");
    //   switch (checkResponseStatus(response.status.toLowerCase())) {
    //     case APIStatus.success:
    //       return Result.success(mapAccountDetailsEntity(
    //           response.accountData?.accountDetails?.first ??
    //               AccountDetailsData()));
    //     case APIStatus.failure:
    //       return Result.failure(response.errorResponse);
    //   }
    // } catch (e) {
    //   return Result.apiFailure(e);
    // }

    return Result.apiFailure(ErrorResponse("", []));
  }

  @override
  Future<List<String>> getNEFTCodeMasterResponse(String searchString) async {
    try {
      return _masterDatabaseConnector.queryNEFTCodeInBankMaster(
          searchString: searchString);
    } catch (e) {
      return [];
    }
  }
}
