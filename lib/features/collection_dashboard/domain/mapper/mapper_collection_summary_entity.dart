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
          collectionSummaryMetrics: [
            CollectionSummaryMetrics(
              type: CollectionSummaryMetricsType.totalCollection,
              value: item.totalCollectionFtd?.toDouble() ?? 0,
            ),
            CollectionSummaryMetrics(
              type: CollectionSummaryMetricsType.cashDdChkCollection,
              value: item.cashDDChkCollectionFtd?.toDouble() ?? 0,
            ),
            CollectionSummaryMetrics(
              type: CollectionSummaryMetricsType.digitalCollection,
              value: item.digitalCollectionFtd?.toDouble() ?? 0,
            )
          ],
          activityDetails: [
            CollectionSummaryActivity(
                type: CollectionSummaryActivityType.customersContacted,
                value: item.activityDetails?.customerContactedFtd?.toString() ??
                    "0"),
            CollectionSummaryActivity(
                type: CollectionSummaryActivityType.customersVisited,
                value: item.activityDetails?.customerVisitedFtd?.toString() ??
                    "0"),
            CollectionSummaryActivity(
                type: CollectionSummaryActivityType.receiptsIssued,
                value:
                    item.activityDetails?.receiptsIssuedFtd?.toString() ?? "0"),
            CollectionSummaryActivity(
                type: CollectionSummaryActivityType.ptpCount,
                value: item.activityDetails?.ptpCountFtd?.toString() ?? "0"),
            CollectionSummaryActivity(
                type: CollectionSummaryActivityType.ptpDuevsBroken,
                value:
                    item.activityDetails?.ptpDuevsBrokenFtd?.toString() ?? "0")
          ]),
      CollectionSummaryEntity(
          type: CollectionSummaryType.mtd,
          collectionSummaryMetrics: [
            CollectionSummaryMetrics(
              type: CollectionSummaryMetricsType.totalCollection,
              value: item.totalCollectionMtd?.toDouble() ?? 0,
            ),
            CollectionSummaryMetrics(
              type: CollectionSummaryMetricsType.cashDdChkCollection,
              value: item.cashDDChkCollectionMtd?.toDouble() ?? 0,
            ),
            CollectionSummaryMetrics(
              type: CollectionSummaryMetricsType.digitalCollection,
              value: item.digitalCollectionMtd?.toDouble() ?? 0,
            )
          ],
          activityDetails: [
            CollectionSummaryActivity(
                type: CollectionSummaryActivityType.customersContacted,
                value: item.activityDetails?.customerContactedMtd?.toString() ??
                    "0"),
            CollectionSummaryActivity(
                type: CollectionSummaryActivityType.customersVisited,
                value: item.activityDetails?.customerVisitedMtd?.toString() ??
                    "0"),
            CollectionSummaryActivity(
                type: CollectionSummaryActivityType.receiptsIssued,
                value:
                    item.activityDetails?.receiptsIssuedMtd?.toString() ?? "0"),
            CollectionSummaryActivity(
                type: CollectionSummaryActivityType.ptpCount,
                value: item.activityDetails?.ptpCountMtd?.toString() ?? "0"),
            CollectionSummaryActivity(
                type: CollectionSummaryActivityType.ptpDuevsBroken,
                value:
                    item.activityDetails?.ptpDuevsBrokenMtd?.toString() ?? "0")
          ]),
    ];
  }
}
