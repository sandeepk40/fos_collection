import "../../../../core/extensions/dashboard_item_format_extension.dart";
import "../../../../core/extensions/enum_extensions.dart";
import "../../../common/master_config.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../entities/my_task/my_task_entity.dart";
import "../entities/my_task/my_task_type.dart";

class MapperMyTaskEntity {
  List<MyTaskEntity> transform({required Map<String, num?> items}) {
    return items.entries.map((entry) {
      return MyTaskEntity(
          value: entry.value?.toDouble() ?? 0,
          type: entry.key,
          taskType: enumFromString(
              MyTaskType.values, entry.key, MyTaskType.undefined),
          title: entry.key);
    }).toList();
  }

  List<MyTaskEntity> filterBasedOnUserType(
      {required List<MyTaskEntity> items,
      required UserType userType,
      required List<DashboardDataEntity> configData,
      required UserAccessType userAccessType}) {
    var masterConfigValues = configData
        .where((element) =>
            element.usertype == userType &&
            element.item == DashboardItem.myTask &&
            element.userMode == userAccessType)
        .map((element) => element.values)
        .toList()
        .expand((values) => values)
        .whereType<DashboardDataValueEntity>()
        .toList();

    var result = items
        .where((taskItem) =>
            masterConfigValues.any((element) => element.key == taskItem.type))
        .toList();

    for (var taskItem in result) {
      var configValue = masterConfigValues
          .cast<DashboardDataValueEntity?>()
          .firstWhere((element) => element?.key == taskItem.type,
              orElse: () => null);
      if (configValue != null) {
        var index = masterConfigValues.indexOf(configValue);
        taskItem.title = configValue.value;
        taskItem.format = configValue.format;
        taskItem.order = index;
      }
    }
    result.sort((a, b) => a.order.compareTo(b.order));
    return result;
  }
}
