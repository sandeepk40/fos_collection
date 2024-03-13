import "package:collection/collection.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/roll_rate_entity.dart";
import "../../domain/repository/roll_rate_repository.dart";
import "../datasource/remote/roll_rate_api.dart";
import "../model/roll_rate_response_model.dart";

class RollRateRepositoryImpl extends RollRateRepository {
  late final RollRateApi _rollRateApi;
  final NetworkConnectivityInfo networkInfo;

  RollRateRepositoryImpl({
    required this.networkInfo,
    RollRateApi? rollRateApi,
  }) {
    _rollRateApi = rollRateApi ??
        RollRateApi(
          CollectionNetworkClient().dio,
        );
  }

  @override
  Future<Result<Map<String, List<RollRateEntity>?>>> fetchRollRateData() async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      RollRateResponseModel response = await _rollRateApi.getRollRateDetails();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          if (response.data != null) {
            final pageEntity = _transformToPageInform(response.data!);
            return Result.success(pageEntity);
          } else {
            return Result.apiFailure("No Data");
          }
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  Map<String, List<RollRateEntity>?> _transformToPageInform(
      RollRateDataModel data) {
    final listData = _mapRollRateEntityList(data.rollRateData ?? []);
    var groupedMasterMap = <String, List<RollRateEntity>>{};
    final groupedByAgeingMap = groupBy(listData, (e) => e.ageing);
    groupedByAgeingMap.removeWhere((key, value) {
      var noOfContracts =
          value.fold(0, (previousValue, RollRateEntity element) {
        return previousValue + element.noOfContracts;
      });
      return noOfContracts <= 0;
    });
    groupedByAgeingMap.forEach((key, entry) {
      var totalContracts =
          entry.map((e) => e.noOfContracts).reduce((a, b) => a + b);
      entry.forEach(
          (e) => e.percentage = (e.noOfContracts / totalContracts) * 100);
    });
    if (groupedByAgeingMap.keys.length > 1) {
      final groupedByParameter = groupBy(listData, (e) => e.parameter);
      List<RollRateEntity> result = groupedByParameter.entries.map((entry) {
        var noOfContracts =
            entry.value.fold(0, (previousValue, RollRateEntity element) {
          return previousValue + element.noOfContracts;
        });
        return RollRateEntity(
            parameter: entry.key,
            noOfContracts: noOfContracts,
            ageing: kFilterAll,
            percentage: 0);
      }).toList();
      var totalContracts = result.fold(
        0,
        (previousValue, element) => previousValue + element.noOfContracts,
      );
      var updatedList = result.map((e) {
        e.percentage = (e.noOfContracts / totalContracts) * 100;
        return e;
      }).toList();

      groupedMasterMap.addAll({kFilterAll: updatedList});
    }
    groupedMasterMap.addAll(groupedByAgeingMap);
    return groupedMasterMap;
  }

  List<RollRateEntity> _mapRollRateEntityList(List<RollRateData> data) {
    final listData = data
        .map((e) => RollRateEntity(
            parameter: e.parameter ?? "",
            noOfContracts: e.noOfContracts?.toInt() ?? 0,
            ageing: e.ageing ?? "",
            percentage: double.parse(e.percentage ?? "0") ?? 0.0))
        .toList();
    return listData;
  }
}
