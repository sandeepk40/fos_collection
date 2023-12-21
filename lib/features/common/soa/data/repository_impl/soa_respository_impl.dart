import "package:fos_collection/core/constants/app_strings.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/soa_entity.dart";
import "../../domain/repositories/soa_repository.dart";
import "../datasource/remote/soa_api.dart";
import "../model/soa_res_model.dart";

class SOARepositoryImpl extends SOARepository {
  final NetworkConnectivityInfo networkInfo;
  late SOADataApi _soaDataApi;
  SOARepositoryImpl({required this.networkInfo, SOADataApi? soaDataApi}) {
    _soaDataApi = soaDataApi ?? SOADataApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<SOAEntity>> fetchSOADetails(
      String? contractNo, String? userId, String? soaDate) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      SOAResponseModel response = await _soaDataApi.fetchSOADetails(
          accountNo: contractNo, userID: userId, soaDate: soaDate);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(mapSOAEntity(response.data));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  SOAEntity mapSOAEntity(SOAResponseDataModel? soaResponseDataModel) {
    return SOAEntity(
      imageurl: soaResponseDataModel?.imageurl,
      contractNo: soaResponseDataModel?.contractNo,
      dateOfGen: soaResponseDataModel?.dateOfGen,
    );
  }
}
