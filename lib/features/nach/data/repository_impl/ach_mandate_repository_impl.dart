import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/emandate_entity.dart";
import "../../domain/repository/ach_mandatory_repository.dart";
import "../data_source/ach_mandate_api.dart";
import "../model/ach_mandate_request_model.dart";
import "../model/emandate_response_model.dart";

class AchMandateRepositoryImpl extends AchMandatoryRepository {
  late final AchMandateApi _achMandateApi;
  final NetworkConnectivityInfo networkInfo;

  AchMandateRepositoryImpl({
    required this.networkInfo,
    AchMandateApi? achMandateApi,
  }) {
    _achMandateApi = achMandateApi ??
        AchMandateApi(
          CollectionNetworkClient().dio,
        );
  }

  @override
  Future<Result<EMandateEntity>> getEMandateStatus(
      String mobileNumber,
      String loanAccountNumber,
      String requestType,
      String bankAccountNumber) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      EMandateResponseModel response = await _achMandateApi.getEMandateResult(
          requestValues: ACHMandateRequestModel.toJson(
              mobileNumber: mobileNumber,
              loanAccountNumber: loanAccountNumber,
              requestType: requestType,
              bankAccountNumber: bankAccountNumber));
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          if (response.data != null) {
            EMandateEntity eMandateEntity = EMandateEntity();
            eMandateEntity.eMandateStatus = response.data;
            return Result.success(eMandateEntity);
          } else {
            return Result.apiFailure("No Data");
          }
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
