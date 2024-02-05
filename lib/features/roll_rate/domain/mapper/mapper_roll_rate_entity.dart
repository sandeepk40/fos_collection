import "../../data/model/roll_rate_response_model.dart";
import "../entities/roll_rate_entity.dart";

class MapperRollRateEntity {
  List<RollRateEntity> transform(List<RollRateData> data) {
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
