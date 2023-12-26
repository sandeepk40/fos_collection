import "package:database/master/master_database_connector.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:database/master/tables/bank_master.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_constants.dart";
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
  late MasterDatabaseConnector _masterDatabaseConnector;

  BankBranchDepositionRepositoryImpl({
    required this.networkInfo,
    BankBranchDepositionApi? bankBranchDepositionApi,
    MasterDatabaseConnector? masterDatabaseConnector,
  }) {
    // _bankBranchDepositionApi = bankBranchDepositionApi ??
    //     BankBranchDepositionApi(CollectionNetworkClient().dio);
    _masterDatabaseConnector = masterDatabaseConnector ??
        MasterDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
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
          payInSlipNo: "0",
          payInSlipAmount: 0,
          totalNoOfReceipts: 0,
          paymentMode: ""));
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<List<BankMasterDB>> getBankBranchAndCodeListInMasterDb(
      String searchString) async {
    try {
      return _masterDatabaseConnector.queryBankBranchAndCodeListInMaster(
          searchString: searchString);
    } catch (e) {
      return [];
    }
  }
}
