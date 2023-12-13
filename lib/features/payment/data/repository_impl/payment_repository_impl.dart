import "package:database/master/master_database_connector.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:fos_collection/features/payment/data/datasource/remote/payment_api.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../network/network_service.dart";
import "../../../account_details/data/datasource/remote/account_details_api.dart";
import "package:network/repository/models/result.dart";
import "../../domain/entities/payment_hpa_search_entity.dart";
import "../../domain/repositories/payment_repository.dart";

class PaymentRepositoryImpl extends PaymentRepository {
  final NetworkConnectivityInfo networkInfo;
  late PaymentApi _paymentApi;
  late MasterDatabaseConnector _masterDatabaseConnector;

  PaymentRepositoryImpl(
      {required this.networkInfo,
      PaymentApi? paymentApi,
      MasterDatabaseConnector? masterDatabaseConnector,
      AccountDetailsApi? accountDetailsApi}) {
    _paymentApi = paymentApi ?? PaymentApi(CollectionNetworkClient().dio);
    _masterDatabaseConnector = masterDatabaseConnector ??
        MasterDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  Future<Result<PaymentHpaSearchEntity>> searchHpaNumber(
      {String? hpaNumber}) async {
    return Result.apiFailure(ErrorResponse("", []));
  }

  @override
  Future<List<String>> getNEFTCodeMasterResponse(String searchString) async {
    try {
      return _masterDatabaseConnector.queryNEFTCodeInBankMaster(
          searchString: searchString);
    } catch (e) {
      return [];
    }
  }
}
