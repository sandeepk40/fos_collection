import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/linked_loan_executive_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/linked_loan_executive_repository.dart";
import "../datasource/remote/linked_loan_executive_api.dart";
import "../model/linked_loan_executive_response_model.dart";

class LinkedLoanExecutiveRepositoryImpl extends LinkedLoanExecutiveRepository {
  late final LinkedLoanExecutiveApi _linkedLoanExecutiveApi;
  final NetworkConnectivityInfo networkInfo;

  LinkedLoanExecutiveRepositoryImpl({
    required this.networkInfo,
    LinkedLoanExecutiveApi? linkedLoanExecutiveApi,
  }) {
    _linkedLoanExecutiveApi = linkedLoanExecutiveApi ??
        LinkedLoanExecutiveApi(
          CollectionNetworkClient().dio,
        );
  }

  @override
  Future<Result<LinkedLoanExecutiveListEntity>> fetchLinkedExecutives(
      {required String clusterId}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      LinkedLoanExecutiveResponseModel responseModel =
          await _linkedLoanExecutiveApi.fetchLinkedLoans(clusterId);
      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          final linkedLoanExecutiveEntity =
              _mapLinkedLoanExecutives(responseModel);
          return Result.success(linkedLoanExecutiveEntity);
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  LinkedLoanExecutiveListEntity _mapLinkedLoanExecutives(
      LinkedLoanExecutiveResponseModel responseModel) {
    LinkedLoanExecutiveListEntity loanExecutiveListEntity =
        LinkedLoanExecutiveListEntity(
            linkedLoanExecutiveList: responseModel.data
                .map((e) => LinkedLoanExecutiveEntity(
                    executiveName: e.executiveName,
                    executiveContactNumber: e.executiveContactNumber,
                    executiveSapCode: e.executiveSapCode))
                .toList());

    return loanExecutiveListEntity;
  }
}
