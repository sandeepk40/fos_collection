import "../../data/model/roll_rate_response_model.dart";
import "../entities/roll_rate_entity.dart";

class MapperRollRateEntity {
  List<RollRateEntity> transform(List<RollRateData> data) {
    final listData = data
        .map((e) => RollRateEntity(
            parameter: e.parameter ?? "",
            noOfContracts: e.noOfContracts?.toDouble() ?? 0,
            ageing: e.ageing ?? "",
            percentage: e.percentage ?? "0"))
        .toList();
    return listData;
  }
}
