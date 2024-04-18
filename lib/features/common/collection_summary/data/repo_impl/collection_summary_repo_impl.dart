import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/network_helper.dart";
import "../../../../../network/network_service.dart";
import "../../data/model/refresh_collection_summary_response_model.dart";
import "../../domain/repo/collection_summary_repo.dart";
import "../datasource/remote/refresh_collection_summary_api.dart";

class CollectionSummaryRepoImpl extends CollectionSummaryRepo {
  final NetworkConnectivityInfo networkInfo;
  late final RefreshCollectionSummaryApi apiProvider;

  CollectionSummaryRepoImpl(
      {required this.networkInfo,
      RefreshCollectionSummaryApi? apiProvider,
      Storage? storage}) {
    this.apiProvider = apiProvider ??
        RefreshCollectionSummaryApi(
          CollectionNetworkClient().dio,
        );
  }

  @override
  Future<Result<bool>> refreshTeamsData() async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }

    try {
      RefreshCollectionsSummaryResponseModel responseModel =
          await apiProvider.refreshActivityDetails();

      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(true);
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
