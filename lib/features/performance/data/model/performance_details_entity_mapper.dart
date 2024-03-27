import "dart:core";

import "package:intl/intl.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../../notifications/domain/entities/notification_entity.dart";
import "package:database/collection/notifications/tables/collections_notifications_db.dart";

import "../../domain/entities/performance_entity.dart";
import "performance_details_response_model.dart";

class PerformanceDetailsEntityMapper {
  static List<PerformanceEntity> performanceEntityList(
      PerformanceDetailsResponseModel performanceDetailsResponseModel) {
    return performanceDetailsResponseModel.data?.reporteesPerformanceMatrix
        ?.map((e) => PerformanceEntity(
            sapCode: e.sapCode ?? "",
            reporteeName: e.reporteeName ?? "",
            contractCount: e.contractCount?.toInt(),
            collectionEfficiencyPercent: e.collectionEfficiencyPercent?.toDouble(),
            cdEfficiencyPercent: e.cdEfficiencyPercent?.toDouble(),
            fwdFlowPercent: e.fwdFlowPercent?.toDouble(),
            is30Plus6Mob: e.is30Plus6Mob?.toDouble(),
            pnpaCount: e.pnpaCount?.toInt(),
            nilOdPercent: e.nilOdPercent?.toDouble(),
            earlyDeliqPercent: e.earlyDeliqPercent?.toDouble(),
            ageing0PerfPercent: e.ageing0PerfPercent?.toDouble(),
            npaResolutionPercent: e.npaResolutionPercent?.toDouble(),
            bdBook: e.bdBook?.toInt(),
            amountCollected: e.amountCollected?.toDouble(),
            incentive: e.incentive?.toDouble(),
            ageing1FFPercent: e.ageing1FFPercent?.toDouble(),
            ageing2FFPercent: e.ageing2FFPercent?.toDouble(),
            ageing3FFPercent: e.ageing3FFPercent?.toDouble()
    ))
        .toList() ?? [];
  }
}
