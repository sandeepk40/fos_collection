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
    }
  }
}
