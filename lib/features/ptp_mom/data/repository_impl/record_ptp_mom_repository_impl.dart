import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/account_details/data/model/account_details_response_model.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/ptp_mom/domain/entities/hpa_number_enity.dart";
import "package:fos_collection/network/network_service.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";
import "../../domain/repositories/record_ptp_mom_repository.dart";
import "../datasource/remote/record_ptp_mom_api.dart";
import "../model/record_ptp_mom_IdempotentId_req_model.dart";
import "../model/record_ptp_mom_IdempotentId_res_model.dart";
import "../model/record_ptp_mom_req_model.dart";
import "../model/record_ptp_mom_response_model.dart";

class RecordPtpMomRepositoryImpl extends RecordPtpMomRepository {
  final NetworkConnectivityInfo networkInfo;
  late final RecordPtpMomApi _recordPtpMomApi;
  late final AccountDetailsApi _accountDetailsApi;

  RecordPtpMomRepositoryImpl(
      {required this.networkInfo,
      RecordPtpMomApi? recordPtpMomApi,
      AccountDetailsApi? accountDetailsApi}) {
    _recordPtpMomApi =
        recordPtpMomApi ?? RecordPtpMomApi(CollectionNetworkClient().dio); //DioHelper.getDioClient()
    _accountDetailsApi =
        accountDetailsApi ?? AccountDetailsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<HpaNumberEntity>> searchAccountDetailsHpaNumber(
      {String? hpaNumber}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      AccountDetailsResponseModel response = await _accountDetailsApi
          .fetchAccountDetails(hpaNumber: hpaNumber ?? "");
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapAccountDetailsEntity(
              response.accountData?.accountDetails?.first ??
                  AccountDetailsData()));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  HpaNumberEntity mapAccountDetailsEntity(AccountDetailsData? accountData) {
    return HpaNumberEntity(
      hpaNumber: accountData?.loanAccountNumber,
      overDueAmount: accountData?.loanDetails?.totalOverdue.toString(),
      lineOfBusiness: accountData?.loanDetails?.lineOfBusiness,
      contractStatus: accountData?.loanDetails?.contractStatus,
      repoStatus: accountData?.loanDetails?.repoStatus,
      contactAddressEntity: accountData?.primaryBorrower?.contactAddress
          ?.map((e) => ContactAddressEntity(
              type: e.type,
              state: e.state,
              city: e.city,
              addressLine2: e.addressLine2,
              addressLine1: e.addressLine1))
          .toList(),
      contactNumberEntity: accountData?.primaryBorrower?.contactNumber
          ?.map((e) =>
              ContactNumberEntity(type: e.type, phoneNumber: e.phoneNumber))
          .toList(),
      legalInitiated: "", //TODO: need to add from server
    );
  }

  @override
  Future<Result<RecordPtpMomResponseModel>> recordPtpMom(
      {RecordPtpMomRequestModel? recordPtpMomRequestModel}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }

    //TODO: Comment it.
    await Future.delayed(const Duration(seconds: 3));
    return Result.success(RecordPtpMomResponseModel(
        status: "", recordPtpMomResponseData: RecordPtpMomResponseData()));

    //TODO: Uncomment it.
    /*
    try {
      String? idempotentId;
      RecordPtpMomIdempotentIdResponseModel idempotentIdResponseModel =
          await _recordPtpMomApi.createRecordPtpUniqueIdempotentId(
        requestModel:
            RecordPtpMomIdempotentIdRequestModel(requestType: "disposition"),
      );
      switch (checkResponseStatus(idempotentIdResponseModel.status.toLowerCase())) {
        case APIStatus.success:
          idempotentId = idempotentIdResponseModel.data.idempotenetId;
          break;
        case APIStatus.failure:
          return Result.failure(idempotentIdResponseModel.errorResponse);
      }

      RecordPtpMomResponseModel response = await _recordPtpMomApi.recordPtpMom(
          idempotencyId: idempotentId ?? "",
          recordPtpMomRequestModel: recordPtpMomRequestModel);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          List<String> messages = [];
          messages.add(response.recordPtpMomResponseData.message ?? "");
          ErrorResponse errorResponse = ErrorResponse("", messages);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
    */
  }
}
