import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../data/models/remote/landing_page_response_model.dart";
import "../entities/collection_summary/collection_summary_activity_type.dart";
import "../entities/collection_summary/collection_summary_entity.dart";
import "../entities/collection_summary/collection_summary_metrics_type.dart";
import "../entities/collection_summary/collection_summary_type.dart";

class MapperCollectionSummaryEntity {
  List<CollectionSummaryEntity> transform({required CollectionSummary item}) {
    return [
      CollectionSummaryEntity(
          type: CollectionSummaryType.ftd,
          collectionSummaryMetrics: [
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.totalCollection,
              value: item.totalCollectionFtd?.toDouble() ?? 0,
            ),
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.cashDdChkCollection,
              value: item.cashDDChkCollectionFtd?.toDouble() ?? 0,
            ),
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.digitalCollection,
              value: item.digitalCollectionFtd?.toDouble() ?? 0,
            )
          ],
          activityDetails: [
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.customersContacted,
                value: item.activityDetails?.customerContactedFtd
                        ?.toStringAsFixed(0) ??
                    "0"),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.customersVisited,
                value: item.activityDetails?.customerVisitedFtd
                        ?.toStringAsFixed(0) ??
                    "0"),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.receiptsIssued,
                value: item.activityDetails?.receiptsIssuedFtd
                        ?.toStringAsFixed(0) ??
                    "0"),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.ptpCount,
                value: item.activityDetails?.ptpCountFtd?.toStringAsFixed(0) ??
                    "0"),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.ptpDuevsBroken,
                value:
                    item.activityDetails?.ptpDuevsBrokenFtd?.toString() ?? "0")
          ]),
      CollectionSummaryEntity(
          type: CollectionSummaryType.mtd,
          collectionSummaryMetrics: [
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.totalCollection,
              value: item.totalCollectionMtd?.toDouble() ?? 0,
            ),
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.cashDdChkCollection,
              value: item.cashDDChkCollectionMtd?.toDouble() ?? 0,
            ),
            CollectionSummaryMetricsEntity(
              type: CollectionSummaryMetricsType.digitalCollection,
              value: item.digitalCollectionMtd?.toDouble() ?? 0,
            )
          ],
          activityDetails: [
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.customersContacted,
                value: item.activityDetails?.customerContactedMtd
                        ?.toStringAsFixed(0) ??
                    "0"),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.customersVisited,
                value: item.activityDetails?.customerVisitedMtd
                        ?.toStringAsFixed(0) ??
                    "0"),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.receiptsIssued,
                value: item.activityDetails?.receiptsIssuedMtd
                        ?.toStringAsFixed(0) ??
                    "0"),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.ptpCount,
                value: item.activityDetails?.ptpCountMtd?.toStringAsFixed(0) ??
                    "0"),
            CollectionSummaryActivityEntity(
                type: CollectionSummaryActivityType.ptpDuevsBroken,
                value:
                    item.activityDetails?.ptpDuevsBrokenMtd?.toString() ?? "0")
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
    return items.where((value) {
      switch (userType) {
        case UserType.bau:
        case UserType.bfe:
        case UserType.blm:
        case UserType.bre:
        case UserType.bso:
        case UserType.bcv:
        case UserType.csb:
        case UserType.chb:
        case UserType.cnp:
        case UserType.cbd:
        case UserType.bdm:
        case UserType.bpl:
        case UserType.b2w:
          return (value.type == CollectionSummaryMetricsType.totalCollection ||
                  value.type ==
                      CollectionSummaryMetricsType.cashDdChkCollection ||
                  value.type == CollectionSummaryMetricsType.digitalCollection)
              ? true
              : false;
      }
    }).toList();
  }

  List<CollectionSummaryActivityEntity> filterBasedActivityOnUserType(
      {required List<CollectionSummaryActivityEntity> items,
      required UserType userType}) {
    return items.where((value) {
      switch (userType) {
        case UserType.bau:
        case UserType.bfe:
        case UserType.blm:
        case UserType.bre:
        case UserType.bso:
        case UserType.bcv:
        case UserType.csb:
        case UserType.chb:
        case UserType.cnp:
        case UserType.cbd:
        case UserType.bdm:
        case UserType.bpl:
        case UserType.b2w:
          return (value.type ==
                      CollectionSummaryActivityType.customersContacted ||
                  value.type ==
                      CollectionSummaryActivityType.customersVisited ||
                  value.type == CollectionSummaryActivityType.receiptsIssued ||
                  value.type == CollectionSummaryActivityType.ptpCount ||
                  value.type == CollectionSummaryActivityType.ptpDuevsBroken)
              ? true
              : false;
      }
    }).toList();
  }
}
