import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/fe_tracking_entity.dart";
import "../../domain/repositories/fe_tracking_repository.dart";
import "../datasource/fe_tracking_api.dart";
import "../model/fe_tracking_response_model.dart";

class FETrackingRepositoryImpl extends FETrackingRepository {
  late final FETrackingApi _feTrackingApi;
  final NetworkConnectivityInfo networkInfo;

  FETrackingRepositoryImpl({
    required this.networkInfo,
    FETrackingApi? feTrackingApi,
  }) {
    _feTrackingApi = feTrackingApi ??
        FETrackingApi(
          CollectionNetworkClient().dio,
        );
  }

  @override
  Future<Result<FETrackingDataEntity>> getFETrackingDetails(
      {required String userIds}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      FETrackingResponseModel feTrackingResponseModel =
          await _feTrackingApi.getFETrackingList(userIds: userIds);
      switch (
          checkResponseStatus(feTrackingResponseModel.status.toLowerCase())) {
        case APIStatus.success:
          if (feTrackingResponseModel.data != null) {
            return Result.success(FETrackingDataEntity(
                trackingEntity: _getTrackingList(feTrackingResponseModel)));
          } else {
            return Result.apiFailure("No Data");
          }
        case APIStatus.failure:
          return Result.failure(feTrackingResponseModel.errorResponse);
      }
    } catch (e) {
      return Future.value(Fail(ErrorResponse("", [])));
    }
  }

  List<FETrackingEntity> _getTrackingList(
      FETrackingResponseModel? feTrackingResponseModel) {
    return feTrackingResponseModel?.data
            ?.map(
              (e) => FETrackingEntity(
                  empCode: e.empCode,
                  longitude: e.longitude,
                  latitude: e.latitude,
                  updatedDate: e.updatedDate,
                  name: e.name,
                  mobileNo: e.mobileNo),
            )
            .toList() ??
        [];
  }
}
