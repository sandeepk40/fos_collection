import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/date_time_helper.dart";
import "../../../../../../core/utils/fos_number_formatter.dart";
import "../../../../../common/collection_summary/domain/sync_status.dart";
import "../../../../domain/entities/collection_summary/collection_summary_entity.dart";
import "../../../../domain/entities/collection_summary/collection_summary_metrics_type.dart";
import "../header_title_widget.dart";
import "collection_toggle_button_widget.dart";
import "compact_sync_status_widget.dart";
import "home_collection_activity_details_widget.dart";
import "home_collection_summary_item.dart";

class HomeCollectionSummaryWidget extends StatelessWidget {
  final List<CollectionSummaryEntity> myCollectionSummary;
  final bool isSuperVisor;
  final bool isOnline;
  final SyncStatus syncStatus;
  final DateTime? lastSynced;
  final void Function()? onGoActionTapped;
  final void Function()? onRefreshTapped;
  late ValueNotifier<CollectionSummaryEntity> selectedCollectionSummaryNotifier;
  CollectionSummaryEntity? collectionSummaryEntity;

  HomeCollectionSummaryWidget({
    required this.myCollectionSummary,
    bool? isSuperVisor,
    required this.isOnline,
    this.onGoActionTapped,
    this.onRefreshTapped,
    SyncStatus? status,
    this.lastSynced,
  })  : isSuperVisor = isSuperVisor ?? false,
        syncStatus = status ?? SyncStatus.none;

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
                  top: Constants.kPadding24,
                  bottom: Constants.kPadding12,
                ),
                child: HeaderTitleWidget(
                  iconData: isSuperVisor
                      ? FOSIcons.performance_icon
                      : FOSIcons.collection_summary,
                  trailingIconData:
                      (isSuperVisor && isOnline) ? FOSIcons.arrow_icon : null,
                  titleActionIconData: (isSuperVisor && isOnline)
                      ? () {
                          return RawMaterialButton(
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                            onPressed: isRefreshEnabled(syncStatus)
                                ? onRefreshTapped
                                : null,
                            shape: const CircleBorder(),
                            constraints: const BoxConstraints.tightFor(
                              width: Constants.kSize32,
                              height: Constants.kSize32,
                            ),
                            child: Icon(
                              FOSIcons.refresh,
                              color: context
                                  .getColor(AppColor.secondary_blue)
                                  .withAlpha(getAlphaColorForState()),
                              size: Constants.kSize16,
                            ),
                          );
                        }
                      : null,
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
                        Visibility(
                          visible: isSuperVisor,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 16),
                            child: CompactSyncStatusWidget(
                              syncStatus: syncStatus,
                            ),
                          ),
                        ),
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
                                    title: getMetricData(context, e),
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
                      isSuperVisor: isSuperVisor,
                      lastSynced: lastSynced,
                    ),
                  ],
                ),
              ),
              Visibility(
                visible: isSuperVisor,
                child: lastSynced != null
                    ? Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 12, bottom: 12),
                            child: Text(
                              "${context.collectionCommonLocalization.lastSyncedOn}${_formatDate(lastSynced)}",
                              textAlign: TextAlign.left,
                              style: TextStyle(
                                color: context.getColor(AppColor.primary_black),
                                fontSize: 12.0,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      )
                    : SizedBox(),
              )
            ],
          );
        });
  }

  String getMetricData(BuildContext context, CollectionSummaryMetricsEntity e) {
    if (isSuperVisor && lastSynced == null) {
      return context
          .collectionCommonLocalization.dashboardCollectionSummaryNoData;
    } else {
      return "${FosNumberFormatter.formatAmount(e.value, symbol: "${e.unit}")}";
    }
  }

  int getAlphaColorForState() {
    return isRefreshEnabled(syncStatus) ? 255 : 125;
  }

  bool isRefreshEnabled(SyncStatus syncStatus) {
    return syncStatus != SyncStatus.inProgress;
  }

  String _formatDate(DateTime? dateTime) {
    return DateTimeHelper.getCollectionsLastSyncedDate(dateTime);
  }

  String mapToSubTitle(
      BuildContext context, CollectionSummaryMetricsType type) {
    switch (type) {
      case CollectionSummaryMetricsType.totalCollection:
        return context.collectionCommonLocalization.totalCollections;
      case CollectionSummaryMetricsType.cashDDChkCollection:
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
