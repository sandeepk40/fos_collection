import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../data/models/remote/landing_page_response_model.dart";
import "../entities/collection_summary/collection_summary_activity_type.dart";
import "../entities/collection_summary/collection_summary_entity.dart";
import "../entities/collection_summary/collection_summary_metrics_type.dart";
import "../entities/collection_summary/collection_summary_type.dart";

class MapperCollectionSummaryEntity {
  List<CollectionSummaryEntity> transform({required CollectionSummary? item}) {
    return [
      CollectionSummaryEntity(
          type: CollectionSummaryType.ftd,
          collectionSummaryMetrics: [
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.totalCollection,
              value: item?.totalCollectionFtd?.toDouble() ?? -1,
            ),
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.cashDDChkCollection,
              value: item?.cashDDChkCollectionFtd?.toDouble() ?? -1,
            ),
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.digitalCollection,
              value: item?.digitalCollectionFtd?.toDouble() ?? -1,
            ),
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.cashInHand,
              value: item?.cashInHandFtd?.toDouble() ?? -1,
            )
          ],
          activityDetails: [
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.customerContacted,
                value: item?.activityDetails?.customerContactedFtd
                        ?.toStringAsFixed(0) ??
                    ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.customerVisited,
                value: item?.activityDetails?.customerVisitedFtd
                        ?.toStringAsFixed(0) ??
                    ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.receiptsIssued,
                value: item?.activityDetails?.receiptsIssuedFtd
                        ?.toStringAsFixed(0) ??
                    ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.ptpCount,
                value: item?.activityDetails?.ptpCountFtd?.toStringAsFixed(0) ??
                    ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.ptpDuevsBroken,
                value:
                    item?.activityDetails?.ptpDuevsBrokenFtd?.toString() ?? ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.is3PlusBrokenPtp,
                value:
                    item?.activityDetails?.threePlusBrokenPtpFtd?.toString() ??
                        ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.employeesLoggedIn,
                value:
                    item?.activityDetails?.employeesLoggedInFtd?.toString() ??
                        "")
          ]),
      CollectionSummaryEntity(
          type: CollectionSummaryType.mtd,
          collectionSummaryMetrics: [
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.totalCollection,
              value: item?.totalCollectionMtd?.toDouble() ?? -1,
            ),
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.cashDDChkCollection,
              value: item?.cashDDChkCollectionMtd?.toDouble() ?? -1,
            ),
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.digitalCollection,
              value: item?.digitalCollectionMtd?.toDouble() ?? -1,
            ),
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.cashInHand,
              value: item?.cashInHandMtd?.toDouble() ?? -1,
            )
          ],
          activityDetails: [
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.customerContacted,
                value: item?.activityDetails?.customerContactedMtd
                        ?.toStringAsFixed(0) ??
                    ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.customerVisited,
                value: item?.activityDetails?.customerVisitedMtd
                        ?.toStringAsFixed(0) ??
                    ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.receiptsIssued,
                value: item?.activityDetails?.receiptsIssuedMtd
                        ?.toStringAsFixed(0) ??
                    ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.ptpCount,
                value: item?.activityDetails?.ptpCountMtd?.toStringAsFixed(0) ??
                    ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.ptpDuevsBroken,
                value:
                    item?.activityDetails?.ptpDuevsBrokenMtd?.toString() ?? ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.is3PlusBrokenPtp,
                value:
                    item?.activityDetails?.threePlusBrokenPtpMtd?.toString() ??
                        ""),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.employeesLoggedIn,
                value:
                    item?.activityDetails?.employeesLoggedInMtd?.toString() ??
                        "")
          ]),
    ];
  }

  List<CollectionSummaryEntity> filterBasedOnUserType(
      {required List<CollectionSummaryEntity> items,
      required UserType userType}) {
    for (var item in items) {
      item.collectionSummaryMetrics = filterBasedMetricsOnUserType(
              items: item.collectionSummaryMetrics, userType: userType)
          .toList();
      item.activityDetails = filterBasedActivityOnUserType(
              items: item.activityDetails, userType: userType)
          .toList();
    }
    return items;
  }

  List<CollectionSummaryMetricsEntity> filterBasedMetricsOnUserType(
      {required List<CollectionSummaryMetricsEntity> items,
      required UserType userType}) {
    return items.where((metrics) {
      return metrics.value >= 0;
    }).toList();
  }

  List<CollectionSummaryActivityEntity> filterBasedActivityOnUserType(
      {required List<CollectionSummaryActivityEntity> items,
      required UserType userType}) {
    return items.where((activityDetail) {
      return activityDetail.value.isNotEmpty;
    }).toList();
  }
}
