import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../bank_branch_deposition/data/datasource/remote/bank_branch_deposition_api.dart";
import "../../../bank_branch_deposition/data/model/user_mapped_bank_response_model.dart";
import "../../../bank_branch_deposition/domain/entities/bank_branch_deposition_entity.dart";
import "../../../bank_branch_deposition/domain/entities/mapped_bank_detail_entity.dart";
import "package:network/repository/models/result.dart";
import "../../domain/repositories/bank_branch_deposition_repository.dart";
import "../datasource/remote/submit_bank_branch_deposition_api.dart";

import "../../../bank_branch_deposition/domain/repositories/bank_branch_deposition_repository.dart";
import "../model/bank_branch_deposition_response_model.dart";

class BankBranchDepositionRepositoryImpl
    extends BankBranchDepositionRepository {
  final NetworkConnectivityInfo networkInfo;
  late final SubmitBankBranchDepositionApi _bankBranchDepositionApi;

  BankBranchDepositionRepositoryImpl({
    required this.networkInfo,
    SubmitBankBranchDepositionApi? bankBranchDepositionApi,
  }) {
    _bankBranchDepositionApi = bankBranchDepositionApi ??
        SubmitBankBranchDepositionApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<BankBranchDepositionResponseModel>> submitBankBranchDeposition(
      BankBranchDepositionEntity bankBranchDepositionEntity) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      Map<String, dynamic> jsonRequest =
          bankBranchDepositionEntity.getRequestModel().toJson();
      BankBranchDepositionResponseModel responseModel =
          await _bankBranchDepositionApi.submitBankBranchDeposition(
              requestValues: jsonRequest
                ..removeWhere(
                  (key, value) => value == null,
                ));

      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(responseModel);
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
