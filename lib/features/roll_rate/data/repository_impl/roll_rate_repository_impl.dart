import "package:network/repository/models/result.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/roll_rate_page_entity.dart";
import "../../domain/mapper/mapper_roll_rate_page_entity.dart";
import "../../domain/repository/roll_rate_repository.dart";
import "../datasource/remote/roll_rate_api.dart";
import "../model/roll_rate_response_model.dart";

class RollRateRepositoryImpl extends RollRateRepository {
  late final RollRateApi _rollRateApi;
  late final MapperRollRatePageEntity _mapperRollRatePageEntity;

  RollRateRepositoryImpl(
      {RollRateApi? rollRateApi,
      MapperRollRatePageEntity? mapperRollRatePageEntity}) {
    _rollRateApi = rollRateApi ??
        RollRateApi(
          DioHelper.getDioClientMockoon(),
         // CollectionNetworkClient().dio,
        );
    _mapperRollRatePageEntity =
        mapperRollRatePageEntity ?? MapperRollRatePageEntity();
  }

  @override
  Future<Result<RollRatePageEntity>> fetchRollRateData() async {
    try {
      RollRateResponseModel response = await _rollRateApi.getRollRateDetails();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          if (response.data != null) {
            final pageEntity =
                _mapperRollRatePageEntity.transform(response.data!);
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
}
