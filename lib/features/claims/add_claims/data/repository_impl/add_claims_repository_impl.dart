// import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
// import "package:network/repository/models/result.dart";
import "../../../../../network/network_service.dart";
import "../../domain/repositories/add_claims_repository.dart";
import "../datasource/add_claims_api.dart";

class AddClaimsRepositoryImpl extends AddClaimsRepository {
  final NetworkConnectivityInfo networkInfo;
  late AddClaimsApi _addClaimsApi;

  AddClaimsRepositoryImpl({
    required this.networkInfo,
    AddClaimsApi? addClaimsApi,
  }) {
    _addClaimsApi = addClaimsApi ?? AddClaimsApi(CollectionNetworkClient().dio);
  }
}
