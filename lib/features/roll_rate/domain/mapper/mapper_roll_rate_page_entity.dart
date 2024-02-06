import "package:collection/collection.dart";

import "../../../../core/constants/app_strings.dart";
import "../../data/model/roll_rate_response_model.dart";
import "../entities/roll_rate_entity.dart";
import "../entities/roll_rate_page_entity.dart";
import "mapper_roll_rate_entity.dart";

class MapperRollRatePageEntity {
  final MapperRollRateEntity mapperRollRateEntity;

  MapperRollRatePageEntity({
    MapperRollRateEntity? mapperRollRateEntity,
  }) : mapperRollRateEntity = mapperRollRateEntity ?? MapperRollRateEntity();

  RollRatePageEntity transform(RollRateDataModel data) {
    final listData = mapperRollRateEntity.transform(data.rollRateData ?? []);
    var groupedMasterMap = <String, List<RollRateEntity>>{};
    final groupedByAgeingMap = groupBy(listData, (e) => e.ageing);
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
    return RollRatePageEntity(pageData: groupedMasterMap);
  }
}
