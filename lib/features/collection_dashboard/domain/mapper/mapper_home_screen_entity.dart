import "../../../common/user/domain/entities/user_info_entity.dart";
import "../entities/performance_metric_entity.dart";

class MapperHomeScreenEntity {


  static List<PerformanceMetricEntity> filterPerformanceMetricsBasedOnUserType(
      {required List<PerformanceMetricEntity> performanceMetricList,
      required UserType userType}) {
    return performanceMetricList.where((value) {
      switch (userType) {
        case UserType.bau:
          return (value.type == PerformanceMetricType.ageing1FF ||
                  value.type == PerformanceMetricType.pnPaCountResolution ||
                  value.type == PerformanceMetricType.nilOdToLiveCases)
              ? false
              : true;
        case UserType.blm:
          return (value.type == PerformanceMetricType.ageing1FF ||
                  value.type == PerformanceMetricType.pnPaCountResolution ||
                  value.type == PerformanceMetricType.nilOdToLiveCases)
              ? false
              : true;
        case UserType.bso:
          return (value.type == PerformanceMetricType.forwardFlow ||
                  value.type == PerformanceMetricType.thirtyPlusSixMOB ||
                  value.type == PerformanceMetricType.nilOdToLiveCases)
              ? false
              : true;
        case UserType.bfe:
          return (value.type == PerformanceMetricType.forwardFlow ||
                  value.type == PerformanceMetricType.ageing1FF ||
                  value.type == PerformanceMetricType.pnPaCountResolution)
              ? false
              : true;

        case UserType.bre:
          return (value.type == PerformanceMetricType.ageing1FF ||
                  value.type == PerformanceMetricType.pnPaCountResolution ||
                  value.type == PerformanceMetricType.nilOdToLiveCases)
              ? false
              : true;
        case UserType.bcv:
          return (value.type == PerformanceMetricType.currentDueEfficiency ||
                  value.type == PerformanceMetricType.forwardFlow ||
                  value.type == PerformanceMetricType.ageing1FF ||
                  value.type == PerformanceMetricType.pnPaCountResolution)
              ? false
              : true;

        case UserType.csb:
          return (value.type == PerformanceMetricType.currentDueEfficiency)
              ? true
              : false;
        case UserType.chb:
          return (value.type == PerformanceMetricType.collectiveEfficiency ||
                  value.type == PerformanceMetricType.pnPaCountResolution)
              ? true
              : false;
        case UserType.cnp:
          return (value.type == PerformanceMetricType.collectiveEfficiency ||
                  value.type == PerformanceMetricType.pnPaCountResolution)
              ? true
              : false;
        case UserType.cbd:
          return (value.type == PerformanceMetricType.collected ||
                  value.type == PerformanceMetricType.bDBook)
              ? true
              : false;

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
