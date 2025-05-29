import "package:dls/widgets/sticky_table/header_row.dart";

import "../../common/master_config.dart";

extension HeaderFormatTypeExt on DashboardItemFormat {
  HeaderFormatType mapToTableHeaderFormatType() {
    switch (this) {
      case DashboardItemFormat.percentage:
        return HeaderFormatType.percent;
      case DashboardItemFormat.amount:
        return HeaderFormatType.amount;
      case DashboardItemFormat.none:
        return HeaderFormatType.numeric;
      case DashboardItemFormat.invalid:
        return HeaderFormatType.numeric;
      case DashboardItemFormat.yesOrNo:
        return HeaderFormatType.none;
      case DashboardItemFormat.outOf:
        return HeaderFormatType.outOf;
      case DashboardItemFormat.distance:
        return HeaderFormatType.distance;
      case DashboardItemFormat.checkBox:
        return HeaderFormatType.checkBox;
      case DashboardItemFormat.string:
        return HeaderFormatType.string;
    }
  }
}

extension DashboardItemFormatExt on HeaderFormatType {
  DashboardItemFormat mapToTableDashboardItemFormat() {
    switch (this) {
      case HeaderFormatType.amount:
        return DashboardItemFormat.amount;
      case HeaderFormatType.percent:
        return DashboardItemFormat.percentage;
      case HeaderFormatType.yesOrNo:
        return DashboardItemFormat.none;
      case HeaderFormatType.outOf:
        return DashboardItemFormat.outOf;
      case HeaderFormatType.distance:
        return DashboardItemFormat.distance;
      case HeaderFormatType.checkBox:
        return DashboardItemFormat.checkBox;
      case HeaderFormatType.none:
      case HeaderFormatType.numeric:
        return DashboardItemFormat.none;
      case HeaderFormatType.string:
        return DashboardItemFormat.string;
    }
  }
}
