import "dart:convert";

import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/disposition_history_entity.dart";
import "../../domain/repositories/disposition_history_repository.dart";
import "../datasource/remote/disposition_history_api.dart";
import "../model/disposition_history_res_model.dart";

class DispositionHistoryRepositoryImpl extends DispositionHistoryRepository {
  final NetworkConnectivityInfo networkInfo;
  late DispositionHistoryApi _ptpMomHistoryApi;

  DispositionHistoryRepositoryImpl(
      {required this.networkInfo, DispositionHistoryApi? ptpMomHistoryApi}) {
    _ptpMomHistoryApi = ptpMomHistoryApi ??
        DispositionHistoryApi(
            CollectionNetworkClient().dio); //DioHelper.getDioClient()
  }

  @override
  Future<Result<List<DispositionHistoryEntity>>> fetchDispositionHistory(
      String hpaNumber) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      DispositionHistoryRespModel response =
          await _ptpMomHistoryApi.fetchDispositionHistory(hpaNumber);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(mapDispositionHistoryEntity(response.data));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<DispositionHistoryEntity> mapDispositionHistoryEntity(
      List<DispositionHistoryModel>? dispositionHistory) {
    return dispositionHistory
            ?.map((obj) => DispositionHistoryEntity(
                referenceNumber: obj.referenceNumber,
                creationDate: obj.creationDate,
                modeOfContact: obj.modeOfContact,
                disposition: obj.disposition,
                subDisposition: obj.subDisposition ?? "",
                actionCode: obj.actionCode))
            .toList() ??
        [];
  }
}
