import "my_task_type.dart";

class MyTaskEntity {
  final MyTaskType type;
  final double value;
  final String? unit;

  MyTaskEntity({
    required this.type,
    required this.value,
    this.unit = "",
  });
}
