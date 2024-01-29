import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../domain/entities/collection_summary_entity.dart";
import "home_collection_activity_details_item.dart";

class HomeCollectionActivityDetailsWidget extends StatelessWidget {
  final List<CollectionSummaryActivity> myCollectionSummaryWidgetList;
  HomeCollectionActivityDetailsWidget(
      {super.key, required this.myCollectionSummaryWidgetList});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return HomeCollectionActivityDetailsItem(
          title:
              mapToSubTitle(context, myCollectionSummaryWidgetList[index].type),
          count:
              "${myCollectionSummaryWidgetList[index].value} ${myCollectionSummaryWidgetList[index].unit}",
        );
      },
      itemCount: myCollectionSummaryWidgetList.length,
    );
  }

  String mapToSubTitle(
      BuildContext context, CollectionSummaryActivityType type) {
    switch (type) {
      case CollectionSummaryActivityType.customersContacted:
        return context.collectionCommonLocalization.noOfCustomersContacted;
      case CollectionSummaryActivityType.customersVisited:
        return context.collectionCommonLocalization.noOfVisits;
      case CollectionSummaryActivityType.receiptsIssued:
        return context.collectionCommonLocalization.noOfReceiptsIssued;
      case CollectionSummaryActivityType.ptpCount:
        return context.collectionCommonLocalization.noOfPTPsTaken;
      case CollectionSummaryActivityType.ptpDuevsBroken:
        return context.collectionCommonLocalization.noOfBrokenPTPvsDue;
      case CollectionSummaryActivityType.undefined:
        return context.collectionCommonLocalization.undefined;
    }
  }
}
