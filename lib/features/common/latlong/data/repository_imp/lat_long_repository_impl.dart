import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../network/network_service.dart";
import "../../domain/repositories/lat_long_repository.dart";
import "../datasource/remote/lat_long_api.dart";
import "../model/lat_long_response_model.dart";

class LatLongRepositoryImpl extends LatLongRepository {
  final NetworkConnectivityInfo networkInfo;
  late final LatLongApi _latLongApi;

  LatLongRepositoryImpl(
      {required this.networkInfo, required LatLongApi? latLongApi}) {
    _latLongApi = latLongApi ?? LatLongApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result> fetchLatLong({required String address}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(
          ErrorResponse("Offline", ["Please check network!!"]));
    }
    try {
      LatLongResponseModel response =
          await _latLongApi.fetchLatLong(address: address);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          if (response.resultData != null &&
              response.resultData!.results != null &&
              (response.resultData!.results?.isNotEmpty ?? false)) {
            return Result.success(
                response.resultData?.results?.first.geometry?.location);
          } else {
            return Result.failure(
                ErrorResponse("No Data", ["Location not found."]));
          }
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.failure(ErrorResponse("Exception", [e.toString()]));
    }
  }
}
