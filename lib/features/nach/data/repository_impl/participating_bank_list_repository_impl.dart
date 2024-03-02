import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/utils/network_helper.dart";
import "../../domain/repository/participating_bank_list_repository.dart";
import "../data_source/participating_bank_list_api.dart";

class ParticipatingBankListRepositoryImpl
    extends ParticipatingBankListRepository {
  late ParticipatingBankListApi _participatingBankListApi;
  final NetworkConnectivityInfo networkInfo;

  ParticipatingBankListRepositoryImpl(
      {ParticipatingBankListApi? participatingBankListApi,
      required this.networkInfo}) {
    _participatingBankListApi = participatingBankListApi ??
        ParticipatingBankListApi(
          //CollectionNetworkClient().dio,
          DioHelper.getDioClientMockoon(),
        );
  }

  @override
  Future<Result> getParticipatingBankList() {
    try {
      return Future.value(Success(""));
    } catch (e) {
      return Future.value(Fail(ErrorResponse("", [])));
    }
  }
}
