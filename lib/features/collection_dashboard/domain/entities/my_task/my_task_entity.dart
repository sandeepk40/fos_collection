import "../../../../common/master_config.dart";
import "my_task_type.dart";

class MyTaskEntity {
  final String type;
  final MyTaskType taskType;
  String? title;
  final double value;
  DashboardItemFormat format;

  MyTaskEntity({
    required this.type,
    required this.taskType,
    required this.value,
    required this.title,
    this.format = DashboardItemFormat.none,
  });
}
