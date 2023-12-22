import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/bank_branch_deposition_entity.dart";
import "package:network/repository/models/result.dart";

import "../../domain/repositories/bank_branch_deposition_repository.dart";
import "../datasource/remote/bank_branch_deposition_api.dart";

class BankBranchDepositionRepositoryImpl
    extends BankBranchDepositionRepository {
  final NetworkConnectivityInfo networkInfo;
  late final BankBranchDepositionApi _bankBranchDepositionApi;

  BankBranchDepositionRepositoryImpl({
    required this.networkInfo,
    BankBranchDepositionApi? bankBranchDepositionApi,
  }) {
    // _bankBranchDepositionApi =
    //     bankBranchDepositionApi ?? BankBranchDepositionApi(/*CollectionNetworkClient().dio*/);
  }
  @override
  Future<Result<BankBranchDepositionEntity>>
      fetchBankBranchDepositionDetail() async {
    // TODO: implement fetchBankBranchDepositionDetail

    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      /* ViewPayInSlipRespModel response =
      await _viewPayInSlipApi.fetchViewPayInSlips();

      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          List<ViewPayInSlipEntity> viewPayInSlips =
          mapViewPayInSlipEntity(response.data?.viewPayInSlips ?? []);
          return Result.success(ViewPayInSlipDataEntity(viewPayInSlips));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }*/
      return Result.success(BankBranchDepositionEntity(
          payInSlipNo: 0,
          payInSlipAmount: 0,
          totalNoOfReceipts: 0,
          paymentMode: ""));
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
