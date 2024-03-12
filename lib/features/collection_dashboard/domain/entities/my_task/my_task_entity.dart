import "../../../../common/master_config.dart";
import "my_task_type.dart";

class MyTaskEntity {
  final String type;
  final MyTaskType taskType;
  int order;
  String? title;
  final double value;
  DashboardItemFormat format;

  MyTaskEntity({
    required this.type,
    required this.taskType,
    required this.value,
    required this.title,
    this.order = 0,
    this.format = DashboardItemFormat.none,
  });
}
