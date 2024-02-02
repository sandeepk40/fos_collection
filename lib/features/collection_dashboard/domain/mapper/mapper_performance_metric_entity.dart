import "../../../../core/extensions/enum_extensions.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../entities/performance/performance_metric_entity.dart";
import "../entities/performance/performance_metric_type.dart";

class MapperPerformanceMetricEntity {
  List<PerformanceMetricEntity> transform(
      {required Map<String, num?> items}) {
    return items.entries
        .map((entry) => PerformanceMetricEntity(
            value: entry.value?.toDouble() ?? 0,
            type: enumFromString(PerformanceMetricType.values, entry.key,
                PerformanceMetricType.undefined)))
        .toList();
  }

  List<PerformanceMetricEntity> filterBasedOnUserType(
      {required List<PerformanceMetricEntity> items,
      required UserType userType}) {
    return items.where((value) {
      switch (userType) {
        case UserType.bau:
          return (value.type == PerformanceMetricType.collectionEfficiency ||
                  value.type == PerformanceMetricType.cdEfficiency ||
                  value.type == PerformanceMetricType.forwardFlowCases ||
                  value.type == PerformanceMetricType.is30Plus6MOB)
              ? true
              : false;
        case UserType.blm:
          return (value.type == PerformanceMetricType.collectionEfficiency ||
                  value.type == PerformanceMetricType.cdEfficiency ||
                  value.type == PerformanceMetricType.forwardFlowCases ||
                  value.type == PerformanceMetricType.is30Plus6MOB)
              ? true
              : false;
        case UserType.bso:
          return (value.type == PerformanceMetricType.collectionEfficiency ||
                  value.type == PerformanceMetricType.cdEfficiency ||
                  value.type == PerformanceMetricType.ageing1FFPerf ||
                  value.type == PerformanceMetricType.pnpaCount)
              ? true
              : false;
        case UserType.bfe:
          return (value.type == PerformanceMetricType.collectionEfficiency ||
                  value.type == PerformanceMetricType.cdEfficiency ||
                  value.type == PerformanceMetricType.is30Plus6MOB ||
                  value.type == PerformanceMetricType.nilODToLivePercent)
              ? true
              : false;

        case UserType.bre:
          return (value.type == PerformanceMetricType.collectionEfficiency ||
                  value.type == PerformanceMetricType.cdEfficiency ||
                  value.type == PerformanceMetricType.forwardFlowCases ||
                  value.type == PerformanceMetricType.is30Plus6MOB)
              ? true
              : false;

        case UserType.bcv:
          return false;
        case UserType.csb:
          return false;
        case UserType.chb:
          return false;
        case UserType.cnp:
          return false;
        case UserType.cbd:
          return false;
        case UserType.bdm:
          return false;
        case UserType.bpl:
          return false;
        case UserType.b2w:
          return false;
      }
    }).toList();
  }
}
