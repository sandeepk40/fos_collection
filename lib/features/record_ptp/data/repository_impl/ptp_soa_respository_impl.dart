import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/network/soa_service_network.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../network/network_service.dart";
import "../../domain/repositories/ptp_soa_repository.dart";
import "../datasource/remote/ptp_soa_api.dart";
import "../model/ptp_soa_res_model.dart";

class PtpSOARepositoryImpl extends PtpSOARepository {
  final NetworkConnectivityInfo networkInfo;
  late PtpSOADataApi _ptpSOADataApi;
  PtpSOARepositoryImpl(
      {required this.networkInfo, PtpSOADataApi? ptpSOADataApi}) {
    _ptpSOADataApi = ptpSOADataApi ??
        PtpSOADataApi(CollectionNetworkClient().dio); //DioHelper.getDioClient()
  }

  @override
  Future<Result<PtpSOAResponseModel>> fetchSOADetails(
      String? contractNo, String? userId, String? soaDate) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      PtpSOAResponseModel response = await _ptpSOADataApi.fetchSOADetails(
          accountNo: contractNo, userID: userId, soaDate: soaDate);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
