import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../domain/entities/collection_summary/collection_summary_activity_type.dart";
import "../../../../domain/entities/collection_summary/collection_summary_entity.dart";
import "home_collection_activity_details_item.dart";

class HomeCollectionActivityDetailsWidget extends StatelessWidget {
  final List<CollectionSummaryActivityEntity> myCollectionSummaryWidgetList;
  final bool isSuperVisor;
  final DateTime? lastSynced;

  HomeCollectionActivityDetailsWidget({
    super.key,
    required this.myCollectionSummaryWidgetList,
    this.lastSynced,
    required this.isSuperVisor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
              left: Constants.kPadding16,
              top: Constants.kPadding8,
              bottom: Constants.kPadding8),
          child: Text(
            context.collectionCommonLocalization.activityDetails,
            style: TextStyle(
                fontSize: Constants.kSize14,
                fontWeight: FontWeight.w600,
                color: context.getColor(AppColor.primary_black)),
          ),
        ),
        ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final item = myCollectionSummaryWidgetList[index];
            return HomeCollectionActivityDetailsItem(
              title: mapToSubTitle(context, item.type),
              count: getMetricDataValue(context, item),
            );
          },
          itemCount: myCollectionSummaryWidgetList.length,
        ),
      ],
    );
  }

  String getMetricDataValue(
      BuildContext context, CollectionSummaryActivityEntity item) {
    if (isSuperVisor && lastSynced == null) {
      return context
          .collectionCommonLocalization.dashboardCollectionSummaryNoData;
    } else {
      return "${item.value} ${item.unit}";
    }
  }

  String mapToSubTitle(
      BuildContext context, CollectionSummaryActivityType type) {
    switch (type) {
      case CollectionSummaryActivityType.customerContacted:
        return context.collectionCommonLocalization.noOfCustomersContacted;
      case CollectionSummaryActivityType.customerVisited:
        return context.collectionCommonLocalization.noOfVisits;
      case CollectionSummaryActivityType.receiptsIssued:
        return context.collectionCommonLocalization.noOfReceiptsIssued;
      case CollectionSummaryActivityType.ptpCount:
        return context.collectionCommonLocalization.noOfPTPsTaken;
      case CollectionSummaryActivityType.ptpDuevsBroken:
        return context.collectionCommonLocalization.noOfBrokenPTPvsDue;
      case CollectionSummaryActivityType.is3PlusBrokenPtp:
        return context.collectionCommonLocalization.threePlusBrokenPtp;
      case CollectionSummaryActivityType.employeesLoggedIn:
        return context.collectionCommonLocalization.employeesLoggedIn;
      case CollectionSummaryActivityType.undefined:
      case CollectionSummaryActivityType.noOfCustomersThatCannotPay:
      case CollectionSummaryActivityType.noOfCustomersThatWillNotPay:
      case CollectionSummaryActivityType.noOfCustomersNonContactable:
      case CollectionSummaryActivityType.distance:
        return context.collectionCommonLocalization.undefined;
    }
  }
}
