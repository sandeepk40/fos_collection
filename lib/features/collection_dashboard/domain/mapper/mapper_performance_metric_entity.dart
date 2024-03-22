import "../../../../core/extensions/dashboard_item_format_extension.dart";
import "../../../common/master_config.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../entities/performance/performance_metric_entity.dart";

class MapperPerformanceMetricEntity {
  List<PerformanceMetricEntity> transform({required Map<String, num?> items}) {
    return items.entries
        .map((entry) => PerformanceMetricEntity(
            value: entry.value?.toDouble() ?? 0,
            type: entry.key,
            title: entry.key))
        .toList();
  }

  List<PerformanceMetricEntity> filterBasedOnUserType(
      {required List<PerformanceMetricEntity> items,
      required UserType userType,
      required List<DashboardDataEntity> configData,
      required UserAccessType userAccessType}) {
    var masterConfigValues = configData
        .where((element) =>
            element.usertype == userType &&
            element.item == DashboardItem.performance &&
            element.userMode == userAccessType)
        .map((element) => element.values)
        .toList()
        .expand((values) => values)
        .whereType<DashboardDataValueEntity>()
        .toList();

    var result = items
        .where((performanceItem) => masterConfigValues
            .any((element) => element.key == performanceItem.type))
        .toList();

    for (var performanceItem in result) {
      var configValue = masterConfigValues
          .cast<DashboardDataValueEntity?>()
          .firstWhere((element) => element?.key == performanceItem.type,
              orElse: () => null);
      if (configValue != null) {
        var index = masterConfigValues
            .cast<DashboardDataValueEntity?>()
            .indexOf(configValue);
        performanceItem.title = configValue.value;
        performanceItem.format = configValue.format;
        performanceItem.order = index;
      }
    }
    result.sort((a, b) => a.order.compareTo(b.order));
    return result;
  }
}
