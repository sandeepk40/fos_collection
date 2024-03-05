import "dart:convert";
import "dart:typed_data";

import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../network/network_service.dart";
import "../../domain/entities/get_statcard_entity.dart";
import "../../domain/repositories/get_statcard_repository.dart";
import "../datasource/remote/get_statcard_api.dart";
import "../model/get_statcard_request_model.dart";
import "../model/get_statcard_response_model.dart";

class GetStatCardRepositoryImpl extends GetStatCardRepository {
  final NetworkConnectivityInfo networkInfo;
  late final GetStatCardApi _getStatCardApi;

  GetStatCardRepositoryImpl(
      {required this.networkInfo, required GetStatCardApi? getStatCardApi}) {
    _getStatCardApi =
        getStatCardApi ?? GetStatCardApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<GetStatCardEntity>> getStatCardPDF(
      {GetStatCardRequestModel? getStatCardRequestModel}) async {
    // if (await networkInfo.isConnected() == false) {
    //   return Result.failure(response.errorResponse);
    // }
    try {
      GetStatCardResponseModel response =
          await _getStatCardApi.fetchStatCardPDF(
              hpaNumber: getStatCardRequestModel?.hpaNumber ?? "");
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          final pdfToList =
              json.decode(response.statCardData ?? "").cast<int>().toList();
          return Result.success(
            GetStatCardEntity(
              pdfData: Uint8List.fromList(pdfToList),
            ),
          );
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
