import "package:database/master/master_database_connector.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:database/master/tables/bank_master.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/add_bank_account_entity.dart";
import "../../domain/repository/add_bank_account_repository.dart";
import "../data_source/add_bank_account_api.dart";
import "../model/add_bank_account_request_model.dart";

class AddBankAccountRepositoryImpl extends AddBankAccountRepository {
  late final AddBankAccountApi _addBankAccountApi;
  late MasterDatabaseConnector _masterDatabaseConnector;
  final NetworkConnectivityInfo networkInfo;

  AddBankAccountRepositoryImpl({
    required this.networkInfo,
    AddBankAccountApi? addBankAccountApi,
    MasterDatabaseConnector? masterDatabaseConnector,
  }) {
    _masterDatabaseConnector = masterDatabaseConnector ??
        MasterDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
    _addBankAccountApi = addBankAccountApi ??
        AddBankAccountApi(
          CollectionNetworkClient().dio,
          //DioHelper.getDioClientMockoon(),
        );
  }

  @override
  Future<Result> submitAddAccount(
      {required AddBankAccountEntity addBankAccountEntity}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      var addBankAccountResponse = await _addBankAccountApi.addBankAccount(
          requestValues:
              AddBankAccountRequestModel.toJson(addBankAccountEntity));
      switch (
          checkResponseStatus(addBankAccountResponse.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(addBankAccountResponse);
        case APIStatus.failure:
          return Result.failure(addBankAccountResponse.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<BankMasterDB?> getBankInBankMasterDb(String searchString) async {
    try {
      return _masterDatabaseConnector.queryBankInBankMaster(
          neftCode: searchString);
    } catch (e) {
      return null;
    }
  }
}
