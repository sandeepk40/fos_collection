import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../collection_dashboard/domain/entities/collection_summary/collection_summary_entity.dart";
import "../../../../../../collection_dashboard/presentation/ui/widgets/collection_summary/home_collection_activity_details_widget.dart";
import "../../../../../../common/collection_summary/domain/sync_status.dart";

class SmeHomeCollectionSummaryWidget extends StatelessWidget {
  final List<CollectionSummaryEntity> myCollectionSummary;
  final bool isSuperVisor;
  final bool isOnline;
  final SyncStatus syncStatus;
  final DateTime? lastSynced;
  final void Function()? onGoActionTapped;
  final void Function()? onRefreshTapped;
  late ValueNotifier<CollectionSummaryEntity> selectedCollectionSummaryNotifier;
  CollectionSummaryEntity? collectionSummaryEntity;

  SmeHomeCollectionSummaryWidget({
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
    return ValueListenableBuilder<CollectionSummaryEntity>(
        valueListenable: selectedCollectionSummaryNotifier,
        builder: (context, value, child) {
          return Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: Constants.kSize14),
                child: Row(
                  children: [
                    Icon(
                      FOSIcons.collection_summary,
                      color: context.getColor(AppColor.primary_black),
                      size: Constants.kSize16,
                    ),
                    Expanded(
                      child: Padding(
                        padding:
                            const EdgeInsets.only(left: Constants.kPadding8),
                        child: Row(
                          children: [
                            Text(
                              "Collection summary",
                              style: TextStyle(
                                  fontSize: Constants.kSize14,
                                  fontWeight: FontWeight.w600,
                                  color:
                                      context.getColor(AppColor.primary_black)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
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
                    SizedBox(
                      height: 10,
                    ),
                    HomeCollectionActivityDetailsWidget(
                      myCollectionSummaryWidgetList:
                          selectedCollectionSummaryNotifier
                              .value.activityDetails,
                      isSuperVisor: isSuperVisor,
                      lastSynced: lastSynced,
                    ),
                    SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              )
            ],
          );
        });
  }
}
