import "package:dls/assets/constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/ptp_mom/data/model/hpa_number_search_response_model.dart";
import "package:fos_collection/features/ptp_mom/domain/entities/hpa_number_enity.dart";
import "package:fos_collection/network/network_service.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";
import "../../domain/repositories/record_ptp_mom_repository.dart";
import "../datasource/remote/record_ptp_mom_api.dart";
import "../model/record_ptp_mom_req_model.dart";
import "../model/record_ptp_mom_response_model.dart";

class RecordPtpMomRepositoryImpl extends RecordPtpMomRepository {
  final NetworkConnectivityInfo networkInfo;
  late final RecordPtpMomApi _recordPtpMomApi;

  RecordPtpMomRepositoryImpl(
      {required this.networkInfo, RecordPtpMomApi? accountDetailsApi}) {
    _recordPtpMomApi =
        accountDetailsApi ?? RecordPtpMomApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<HpaNumberEntity>> searchAccountDetailsHpaNumber(
      {String? hpaNumber}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      HpaNumberSearchResponseModel response = await _recordPtpMomApi
          .searchAccountDetailsUsingHpaNumber(hpaNumber: hpaNumber ?? "");
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(
              mapAccountDetailsEntity(response.accountDetails));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  HpaNumberEntity mapAccountDetailsEntity(AccountDetails accountDetails) {
    return HpaNumberEntity(
      hpaNumber: accountDetails.loanAccountNumber,
      overDueAmount: accountDetails.overDueAmount,
      legalInitiated: accountDetails.legalInitiated,
      contactAddressEntity: accountDetails.contactAddress
          ?.map((e) => ContactAddressEntity(
              type: e.type,
              state: e.state,
              city: e.city,
              addressLine2: e.addressLine2,
              addressLine1: e.addressLine1))
          .toList(),
      contactNumberEntity: accountDetails.contactNumber
          ?.map((e) =>
              ContactNumberEntity(type: e.type, phoneNumber: e.phoneNumber))
          .toList(),
    );
  }

  @override
  Future<Result<RecordPtpMomResponseModel>> recordPtpMom(
      {RecordPtpMomRequestModel? recordPtpMomRequestModel}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      RecordPtpMomResponseModel response = await _recordPtpMomApi
          .recordPtpMom(recordPtpMomRequestModel: recordPtpMomRequestModel);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
