import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/verify_account_status_request_entity.dart";
import "../../domain/entities/verify_account_status_response_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repository/penny_drop_repository.dart";
import "../data_source/penny_drop_api.dart";
import "../model/verify_account_status_request_model.dart";
import "../model/verify_account_status_response_model.dart";

class PennyDropRepositoryImpl extends PennyDropRepository {
  late final PennyDropApi _pennyDropApi;
  final NetworkConnectivityInfo networkInfo;

  PennyDropRepositoryImpl(
      {required this.networkInfo, PennyDropApi? pennyDropApi}) {
    _pennyDropApi = pennyDropApi ?? PennyDropApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<VerifyBankAccountStatusResponseEntity>> verifyBankAccountStatus(
      {required VerifyAccountStatusRequestEntity requestEntity}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      VerifyAccountStatusResponseModel response =
          await _pennyDropApi.verifyBankAccountStatus(
              requestValues:
                  VerifyAccountStatusRequestModel.toJson(requestEntity));
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          VerifyBankAccountStatusResponseEntity verifyBankAccountStatusEntity =
              VerifyBankAccountStatusResponseEntity();
          verifyBankAccountStatusEntity.accountName =
              response.data?.accountName;
          verifyBankAccountStatusEntity.accountNumber =
              response.data?.accountNumber;
          verifyBankAccountStatusEntity.statusAsPerSource =
              response.data?.statusAsPerSource;
          verifyBankAccountStatusEntity.score = response.data?.score;
          verifyBankAccountStatusEntity.result = response.data?.result;
          verifyBankAccountStatusEntity.errorMessage =
              response.data?.errorMessage;
          return Result.success(verifyBankAccountStatusEntity);
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
