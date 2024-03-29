import "package:flutter_blue_plus/flutter_blue_plus.dart";

import "../../../common/master_config.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../entities/performance/performance_metric_entity.dart";

class MapperPerformanceMetricEntity {
  List<PerformanceMetricEntity> transform(
      {required Map<String, dynamic> items}) {
    return items.entries
        .map((entry) => PerformanceMetricEntity(
            value: getValueType(entry.value),
            type: entry.key,
            title: entry.key))
        .toList();
  }

  double getValueType(dynamic dataValue) {
    switch (dataValue.runtimeType) {
      case bool:
        return dataValue ?? 0 ? 1 : 0;
      case num:
      case int:
      case double:
        return dataValue?.toDouble() ?? 0;
      default:
        return -1;
    }
  }

  List<PerformanceMetricEntity> filterBasedOnUserType(
      {required List<PerformanceMetricEntity> items,
      required UserType userType,
      required List<DashboardDataEntity> configData,
      required UserAccessType userAccessType,
      required ScreenType screenType}) {
    var masterConfigValues = getFilteredMasterConfigData(
        userType: userType,
        configData: configData,
        userAccessType: userAccessType,
        screenType: screenType);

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

  List<DashboardDataValueEntity> getFilteredMasterConfigData(
      {required UserType userType,
      required List<DashboardDataEntity> configData,
      required UserAccessType userAccessType,
      required ScreenType screenType}) {
    return configData
        .where((element) =>
            element.usertype == userType &&
            element.item == DashboardItem.performance &&
            element.screenType == screenType &&
            element.userMode == userAccessType)
        .map((element) => element.values)
        .toList()
        .expand((values) => values)
        .whereType<DashboardDataValueEntity>()
        .toList();
  }
}
