import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/fos_number_formatter.dart";
import "../../../../domain/entities/collection_summary/collection_summary_entity.dart";
import "../../../../domain/entities/collection_summary/collection_summary_metrics_type.dart";
import "../header_title_widget.dart";
import "collection_toggle_button_widget.dart";
import "home_collection_activity_details_widget.dart";
import "home_collection_summary_item.dart";

class HomeCollectionSummaryWidget extends StatelessWidget {
  final List<CollectionSummaryEntity> myCollectionSummary;
  final bool isSuperVisor;
  final bool isOnline;

  final void Function()? onGoActionTapped;

  HomeCollectionSummaryWidget({
    required this.myCollectionSummary,
    bool? isSuperVisor,
    required this.isOnline,
    this.onGoActionTapped,
  }) : isSuperVisor = isSuperVisor ?? false;

  late ValueNotifier<CollectionSummaryEntity> selectedCollectionSummaryNotifier;
  CollectionSummaryEntity? collectionSummaryEntity;

  @override
  Widget build(BuildContext context) {
    selectedCollectionSummaryNotifier =
        ValueNotifier<CollectionSummaryEntity>(myCollectionSummary.first);
    var height = MediaQuery.of(context).size.height;
    return ValueListenableBuilder<CollectionSummaryEntity>(
        valueListenable: selectedCollectionSummaryNotifier,
        builder: (context, value, child) {
          return Column(
            children: [
              Container(
                padding: const EdgeInsets.only(
                    top: Constants.kPadding24, bottom: Constants.kSize12),
                child: HeaderTitleWidget(
                  iconData: isSuperVisor
                      ? FOSIcons.performance_icon
                      : FOSIcons.collection_summary,
                  trailingIconData:( isSuperVisor && isOnline)? FOSIcons.arrow_icon : null,
                  title: isSuperVisor
                      ? context.collectionCommonLocalization.myTeamsActivity
                      : context.collectionCommonLocalization.collectionSummary,
                  onGoActionTapped: onGoActionTapped,
                ),
              ),
              Card(
                clipBehavior: Clip.antiAliasWithSaveLayer,
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Constants.kSize10),
                ),
                color: context.getColor(AppColor.primary_white),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.only(
                              right: Constants.kSize12, top: Constants.kSize8),
                          child: CollectionToggleButtonWidget(
                              onToggleSelectionCallback: (val) {
                                if (myCollectionSummary
                                    .any((element) => element.type == val)) {
                                  selectedCollectionSummaryNotifier.value =
                                      myCollectionSummary.firstWhere(
                                          (element) => element.type == val);
                                }
                              },
                              initial:
                                  selectedCollectionSummaryNotifier.value.type,
                              items: myCollectionSummary
                                  .map((e) => e.type)
                                  .toList()),
                        ),
                      ],
                    ),
                    Container(
                      height: height * 0.065,
                      margin: EdgeInsets.only(
                          left: Constants.kSize12, right: Constants.kSize12),
                      child: LayoutBuilder(
                        builder: (p0, constraints) => SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Container(
                            constraints:
                                BoxConstraints(maxWidth: constraints.maxWidth),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: selectedCollectionSummaryNotifier
                                  .value.collectionSummaryMetrics
                                  .map((e) {
                                return Expanded(
                                  child: HomeCollectionSummaryItem(
                                    title:
                                        "${FosNumberFormatter.formatAmount(e.value, symbol: "${e.unit}")}",
                                    subTitle: mapToSubTitle(context, e.type),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Divider(
                      thickness: Constants.kSize1,
                    ),
                    HomeCollectionActivityDetailsWidget(
                      myCollectionSummaryWidgetList:
                          selectedCollectionSummaryNotifier
                              .value.activityDetails,
                    ),
                  ],
                ),
              ),
            ],
          );
        });
  }

  String mapToSubTitle(
      BuildContext context, CollectionSummaryMetricsType type) {
    switch (type) {
      case CollectionSummaryMetricsType.totalCollection:
        return context.collectionCommonLocalization.totalCollections;
      case CollectionSummaryMetricsType.cashDdChkCollection:
        return context.collectionCommonLocalization.cashDDCheque;
      case CollectionSummaryMetricsType.digitalCollection:
        return context.collectionCommonLocalization.digitalPayments;
      case CollectionSummaryMetricsType.cashInHand:
        return context.collectionCommonLocalization.cashInHand;
      case CollectionSummaryMetricsType.undefined:
        return context.collectionCommonLocalization.undefined;
    }
  }
}
