import "../../../../core/extensions/enum_extensions.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../data/models/remote/landing_page_response_model.dart";
import "../entities/collection_summary_entity.dart";
import "../entities/my_task_entity.dart";
import "../entities/performance_metric_entity.dart";

class MapperCollectionSummaryEntity {
  List<CollectionSummaryEntity> transform({required CollectionSummary item}) {
    return [
      CollectionSummaryEntity(
        type: CollectionSummaryType.ftd,
        totalCollection: item.totalCollectionFtd?.toDouble() ?? 0,
        cashDdChkCollection: item.cashDDChkCollectionFtd?.toDouble() ?? 0,
        digitalCollection: item.digitalCollectionFtd?.toDouble() ?? 0,
        activityDetails: CollectionSummaryActivityDetails(
            customersContacted:
                item.activityDetails?.customerContactedFtd?.toDouble() ?? 0,
            customersVisited:
                item.activityDetails?.customerVisitedFtd?.toDouble() ?? 0,
            receiptsIssued:
                item.activityDetails?.receiptsIssuedFtd?.toDouble() ?? 0,
            ptpCount: item.activityDetails?.ptpCountFtd?.toDouble() ?? 0,
            ptpDuevsBroken:
                item.activityDetails?.ptpDuevsBrokenFtd ?? ""),
      ),
      CollectionSummaryEntity(
        type: CollectionSummaryType.mtd,
        totalCollection: item.totalCollectionMtd?.toDouble() ?? 0,
        cashDdChkCollection: item.cashDDChkCollectionMtd?.toDouble() ?? 0,
        digitalCollection: item.digitalCollectionMtd?.toDouble() ?? 0,
        activityDetails: CollectionSummaryActivityDetails(
            customersContacted:
                item.activityDetails?.customerContactedMtd?.toDouble() ?? 0,
            customersVisited:
                item.activityDetails?.customerVisitedMtd?.toDouble() ?? 0,
            receiptsIssued:
                item.activityDetails?.receiptsIssuedMtd?.toDouble() ?? 0,
            ptpCount: item.activityDetails?.ptpCountMtd?.toDouble() ?? 0,
            ptpDuevsBroken:
                item.activityDetails?.ptpDuevsBrokenMtd ?? ""),
      )
    ];
  }
}
