import "../../../../core/constants/app_strings.dart";
import "../../../account_details/data/datasource/remote/account_details_api.dart";
import "../../../account_details/data/model/account_details_response_model.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/entities/record_ptp_hpa_search_entity.dart";
import "../../../../network/network_service.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";
import "../../domain/repositories/record_ptp_repository.dart";
import "../datasource/remote/record_ptp_api.dart";
import "../model/record_ptp_IdempotentId_req_model.dart";
import "../model/record_ptp_IdempotentId_res_model.dart";
import "../model/record_ptp_req_model.dart";
import "../model/record_ptp_response_model.dart";

class RecordPtpMomRepositoryImpl extends RecordPtpRepository {
  final NetworkConnectivityInfo networkInfo;
  late final RecordPtpApi _recordPtpMomApi;
  late final AccountDetailsApi _accountDetailsApi;

  RecordPtpMomRepositoryImpl(
      {required this.networkInfo,
      RecordPtpApi? recordPtpMomApi,
      AccountDetailsApi? accountDetailsApi}) {
    _recordPtpMomApi = recordPtpMomApi ??
        RecordPtpApi(CollectionNetworkClient().dio); //DioHelper.getDioClient()
    _accountDetailsApi =
        accountDetailsApi ?? AccountDetailsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<RecordPtpHpaSearchEntity>> searchAccountDetailsHpaNumber(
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

  RecordPtpHpaSearchEntity mapAccountDetailsEntity(
      AccountDetailsData? accountData) {
    return RecordPtpHpaSearchEntity(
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
  Future<Result<RecordPtpResponseModel>> recordPtpMom(
      {RecordPtpEntity? recordPtpEntity}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }

    //TODO: Comment it.
    await Future.delayed(const Duration(seconds: 3));
    return Result.success(RecordPtpResponseModel(
        status: "", recordPtpMomResponseData: RecordPtpMomResponseData()));

    //TODO: Uncomment it.
    // var recordPtpRequestModel = recordPtpEntity?.apiPayload();
    // try {
    //   String? idempotentId;
    //   RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
    //       await _recordPtpMomApi.createRecordPtpUniqueIdempotentId(
    //     requestModel:
    //         RecordPtpIdempotentIdRequestModel(requestType: "disposition"),
    //   );
    //   switch (checkResponseStatus(idempotentIdResponseModel.status.toLowerCase())) {
    //     case APIStatus.success:
    //       idempotentId = idempotentIdResponseModel.data.idempotenetId;
    //       break;
    //     case APIStatus.failure:
    //       return Result.failure(idempotentIdResponseModel.errorResponse);
    //   }
    //
    //   RecordPtpResponseModel response = await _recordPtpMomApi.recordPtpMom(
    //       idempotencyId: idempotentId ?? "",
    //       recordPtpMomRequestModel: recordPtpRequestModel);
    //   switch (checkResponseStatus(response.status.toLowerCase())) {
    //     case APIStatus.success:
    //       return Result.success(response);
    //     case APIStatus.failure:
    //       List<String> messages = [];
    //       messages.add(response.recordPtpMomResponseData.message ?? "");
    //       ErrorResponse errorResponse = ErrorResponse("", messages);
    //       return Result.failure(errorResponse);
    //   }
    // } catch (e) {
    //   return Result.apiFailure(e);
    // }
  }
}
