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
            contractCount: e.contractCount,
            collectionEfficiencyPercent: e.collectionEfficiencyPercent,
            cdEfficiencyPercent: e.cdEfficiencyPercent,
            fwdFlowPercent: e.fwdFlowPercent,
            is30Plus6Mob: e.is30Plus6Mob,
            pnpaCount: e.pnpaCount,
            nilOdPercent: e.nilOdPercent,
            earlyDeliqPercent: e.earlyDeliqPercent,
            ageing0PerfPercent: e.ageing0PerfPercent,
            npaResolutionPercent: e.npaResolutionPercent,
            bdBook: e.bdBook,
            amountCollected: e.amountCollected,
            incentive: e.incentive,
            ageing1FFPercent: e.ageing1FFPercent,
            ageing2FFPercent: e.ageing2FFPercent,
            ageing3FFPercent: e.ageing3FFPercent
    ))
        .toList() ?? [];
  }
}
