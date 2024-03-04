import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/participating_banks_entity.dart";
import "../../domain/repository/participating_bank_list_repository.dart";
import "../data_source/participating_bank_list_api.dart";
import "../model/participating_bank_list_response_model.dart";

class ParticipatingBankListRepositoryImpl
    extends ParticipatingBankListRepository {
  late ParticipatingBankListApi _participatingBankListApi;
  final NetworkConnectivityInfo networkInfo;

  ParticipatingBankListRepositoryImpl(
      {ParticipatingBankListApi? participatingBankListApi,
      required this.networkInfo}) {
    _participatingBankListApi = participatingBankListApi ??
        ParticipatingBankListApi(
          CollectionNetworkClient().dio,
        );
  }

  @override
  Future<Result<ParticipatingBankListsEntity>>
      getParticipatingBankList() async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      ParticipatingBankListResponseModel bankParticipatingListResponse =
          await _participatingBankListApi.getParticipatingBankList();
      switch (checkResponseStatus(
          bankParticipatingListResponse.status.toLowerCase())) {
        case APIStatus.success:
          ParticipatingBankListsEntity participatingBankListsEntity =
              ParticipatingBankListsEntity();
          if (bankParticipatingListResponse.data != null) {
            participatingBankListsEntity.data =
                bankParticipatingListResponse.data;
            return Result.success(participatingBankListsEntity);
          } else {
            return Result.apiFailure("No Data");
          }
        case APIStatus.failure:
          return Result.failure(bankParticipatingListResponse.errorResponse);
      }
    } catch (e) {
      return Future.value(Fail(ErrorResponse("", [])));
    }
  }
}
