import "../../data/model/roll_rate_response_model.dart";
import "../entities/roll_rate_page_entity.dart";
import "mapper_roll_rate_entity.dart";
import "package:collection/collection.dart";

class MapperRollRatePageEntity {
  final MapperRollRateEntity mapperRollRateEntity;

  MapperRollRatePageEntity({
    MapperRollRateEntity? mapperRollRateEntity,
  }) : mapperRollRateEntity = mapperRollRateEntity ?? MapperRollRateEntity();

  RollRatePageEntity transform(RollRateDataModel data) {
    final listData = mapperRollRateEntity.transform(data.rollRateData ?? []);
    final groupedData = groupBy(listData, (e) => e.ageing);
    return RollRatePageEntity(pageData: groupedData);
  }
}
