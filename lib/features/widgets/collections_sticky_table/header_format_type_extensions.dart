import "package:dls/widgets/sticky_table/header_row.dart";

import "../../common/master_config.dart";

extension HeaderFormatTypeExt on DashboardItemFormat{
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
    }
  }
}