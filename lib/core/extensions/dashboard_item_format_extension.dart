import "../../features/common/master_config.dart";

extension DashboardItemFormatExt on DashboardItemFormat {
  String applyTo({String? value = ""}) {
    switch (this) {
      case DashboardItemFormat.percentage:
        return "$value%";
      case DashboardItemFormat.amount:
        return "₹$value";
      case DashboardItemFormat.none:
        return "$value";
      case DashboardItemFormat.invalid:
        return "$value";
      case DashboardItemFormat.yesOrNo:
        return "$value";
      case DashboardItemFormat.outOf:
        return "$value";
      case DashboardItemFormat.distance:
        return "$value";
      case DashboardItemFormat.checkBox:
        return "$value";
      case DashboardItemFormat.string:
        return "$value";
    }
  }
}
