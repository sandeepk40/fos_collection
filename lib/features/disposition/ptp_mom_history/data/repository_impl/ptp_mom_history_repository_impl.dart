import "dart:convert";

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
    //TODO: Will remove when api will deploy
    return Result.success(mapPtpMomHistoryEntity(
        PtpMomHistoryDataResp.fromJson(ptpMomHistroySucsessResponse)
            .dispositionHistory));
    //TODO: Will uncomment when api will deploy
    // try {
    //   PtpMomHistoryRespModel response =
    //       await _ptpMomHistoryApi.fetchPtpMomHistory(hpaNumber);
    //   switch (checkResponseStatus(response.status.toLowerCase())) {
    //     case APIStatus.success:
    //       return Result.success(mapPtpMomHistoryEntity(
    //           PtpMomHistoryDataResp.fromJson(ptpMomHistroySucsessResponse)
    //               .dispositionHistory));
    //     case APIStatus.failure:
    //       return Result.failure(response.errorResponse);
    //   }
    // } catch (e) {
    //   return Result.apiFailure(e);
    // }
  }

  PtpMomHistoryDataEntity mapPtpMomHistoryEntity(
      List<PtpMomHistoryModel>? dispositionHistory) {
    return PtpMomHistoryDataEntity(
        ptpMomHistory: dispositionHistory
                ?.map((obj) => PtpMomHistoryEntity(
                      referenceNumber: obj.referenceNumber,
                      creationDate: obj.creationDate,
                      modeOfContact: obj.modeOfContact,
                      disposition: obj.disposition,
                      subDisposition: obj.subDisposition ?? "",
                      filterType: obj.actionCode.toLowerCase() == "ptp"
                          ? PtpMomHistoryFilterType.ptpHistory
                          : PtpMomHistoryFilterType.allMom,
                    ))
                .toList() ??
            []);
  }

  //TODO: Will remove when api will deploy
  final ptpMomHistroySucsessResponse = json.decode('''{"dispositionHistory":[
    {
        "referenceNumber": "LOREM15687",
        "modeOfContact": "Visit",
        "creationDate": "2023-12-25",
        "disposition": "Non-contactable",
        "subDisposition": "Door locked",
        "actionCode": "PTP"
      },
      {
        "referenceNumber": "LOREM13176",
        "modeOfContact": "Call",
        "creationDate": "2023-12-15",
        "disposition": "Call back/Follow up",
        "subDisposition": "Customer is out of station",
        "actionCode": "MOM"
      },
      {
        "referenceNumber": "LOREM13176",
        "modeOfContact": "Call",
        "creationDate": "2023-12-15",
        "disposition": "Call back/Follow up",
        "subDisposition": "Customer is out of station",
        "actionCode": "PTP"
      }
      ]
    }''');
}
