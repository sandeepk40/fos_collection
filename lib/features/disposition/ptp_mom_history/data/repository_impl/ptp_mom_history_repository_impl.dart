import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/ptp_mom_history_entity.dart";
import "../../domain/repositories/ptp_mom_history_repository.dart";
import "../datasource/remote/ptp_mom_history_api.dart";
import "../model/ptp_mom_history_res_model.dart";

class PtpMomHistoryRepositoryImpl extends PtpMomHistoryRepository {
  final NetworkConnectivityInfo networkInfo;
  late PtpMomHistoryApi _ptpMomHistoryApi;

  PtpMomHistoryRepositoryImpl(
      {required this.networkInfo, PtpMomHistoryApi? ptpMomHistoryApi}) {
    _ptpMomHistoryApi = ptpMomHistoryApi ??
        PtpMomHistoryApi(
            CollectionNetworkClient().dio); //DioHelper.getDioClient()
  }

  @override
  Future<Result<PtpMomHistoryDataEntity>> fetchPtpMomHistory(
      String hpaNumber) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    return Result.success(mapPtpMomHistoryEntity());
    // try {
    //   PtpMomHistoryRespModel response =
    //       await _ptpMomHistoryApi.fetchPtpMomHistory(hpaNumber);
    //   switch (checkResponseStatus(response.status.toLowerCase())) {
    //     case APIStatus.success:
    //       return Result.success(
    //           mapPtpMomHistoryEntity(response.data?.viewPayInSlips));
    //     case APIStatus.failure:
    //       return Result.failure(response.errorResponse);
    //   }
    // } catch (e) {
    //   return Result.apiFailure(e);
    // }
  }

  PtpMomHistoryDataEntity mapPtpMomHistoryEntity() {
    return PtpMomHistoryDataEntity(ptpMomHistory: [
      PtpMomHistoryEntity(
          referenceNumber: "REF#LOREM12756",
          creationDate: "24 May 23",
          modeOfContact: "Call",
          disposition: "Refused to pay",
          subDisposition: "Refused to pay",
          filterType: PtpMomHistoryFilterType.ptpHistory
      ),
      PtpMomHistoryEntity(
          referenceNumber: "REF#LOREM12756 Mom",
          creationDate: "24 May 23",
          modeOfContact: "Call",
          disposition: "Refused to pay",
          subDisposition: "Refused to pay",
          filterType: PtpMomHistoryFilterType.allMom
      ),
      PtpMomHistoryEntity(
          referenceNumber: "REF#LOREM12756",
          creationDate: "24 May 23",
          modeOfContact: "Call",
          disposition: "Refused to pay",
          subDisposition: "Refused to pay",
          filterType: PtpMomHistoryFilterType.ptpHistory
      ),
      PtpMomHistoryEntity(
          referenceNumber: "REF#LOREM12756 Mom",
          creationDate: "24 May 23",
          modeOfContact: "Call",
          disposition: "Refused to pay",
          subDisposition: "Refused to pay",
          filterType: PtpMomHistoryFilterType.allMom
      ),
      PtpMomHistoryEntity(
          referenceNumber: "REF#LOREM12756",
          creationDate: "24 May 23",
          modeOfContact: "Call",
          disposition: "Refused to pay",
          subDisposition: "Refused to pay",
          filterType: PtpMomHistoryFilterType.ptpHistory
      ),
      PtpMomHistoryEntity(
          referenceNumber: "REF#LOREM12756",
          creationDate: "24 May 23",
          modeOfContact: "Call",
          disposition: "Refused to pay",
          subDisposition: "Refused to pay",
          filterType: PtpMomHistoryFilterType.allMom
      ),
      PtpMomHistoryEntity(
          referenceNumber: "REF#LOREM12756",
          creationDate: "24 May 23",
          modeOfContact: "Call",
          disposition: "Refused to pay",
          subDisposition: "Refused to pay",
          filterType: PtpMomHistoryFilterType.ptpHistory
      ),
      PtpMomHistoryEntity(
          referenceNumber: "REF#LOREM12756",
          creationDate: "24 May 23",
          modeOfContact: "Call",
          disposition: "Refused to pay",
          subDisposition: "Refused to pay",
          filterType: PtpMomHistoryFilterType.allMom
      ),
      PtpMomHistoryEntity(
          referenceNumber: "REF#LOREM12756",
          creationDate: "24 May 23",
          modeOfContact: "Call",
          disposition: "Refused to pay",
          subDisposition: "Refused to pay",
          filterType: PtpMomHistoryFilterType.allMom
      ),
      PtpMomHistoryEntity(
          referenceNumber: "REF#LOREM12756",
          creationDate: "24 May 23",
          modeOfContact: "Call",
          disposition: "Refused to pay",
          subDisposition: "Refused to pay",
          filterType: PtpMomHistoryFilterType.ptpHistory
      ),
    ]);
  }
}
