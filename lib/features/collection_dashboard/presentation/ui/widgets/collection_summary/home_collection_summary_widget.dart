import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../domain/entities/collection_summary_entity.dart";
import "../header_title_widget.dart";
import "collection_toggle_button_widget.dart";
import "home_collection_activity_details_widget.dart";
import "home_collection_summary_item.dart";

class HomeCollectionSummaryWidget extends StatefulWidget {
  final List<CollectionSummaryEntity> myCollectionSummary;

  HomeCollectionSummaryWidget({required this.myCollectionSummary});

  @override
  State<HomeCollectionSummaryWidget> createState() =>
      _HomeCollectionSummaryWidgetState();
}

class _HomeCollectionSummaryWidgetState
    extends State<HomeCollectionSummaryWidget> {
  CollectionSummaryEntity? collectionSummaryEntity;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(covariant HomeCollectionSummaryWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return widget.myCollectionSummary.isNotEmpty
        ? Column(
            children: [
              Container(
                padding: const EdgeInsets.only(
                    top: Constants.kPadding24, bottom: Constants.kSize12),
                child: HeaderTitleWidget(
                  iconData: FOSIcons.collection_summary,
                  title: context.collectionCommonLocalization.collectionSummary,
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
                              onDataReady: (CollectionSummaryType selected) {
                                /*setState(() {
                                  if (widget.myCollectionSummary.isNotEmpty) {
                                    collectionSummaryEntity =
                                        widget.myCollectionSummary.firstWhere(
                                                (element) => element.type == selected,
                                            orElse: null);
                                  }
                                });*/
                              },
                              onToggleSelectionCallback: (val) {
                                setState(() {
                                  if (widget.myCollectionSummary.isNotEmpty) {
                                    collectionSummaryEntity =
                                        widget.myCollectionSummary.firstWhere(
                                            (element) => element.type == val,
                                            orElse: null);
                                  }
                                });
                              },
                              items: widget.myCollectionSummary
                                  .map((e) => e.type)
                                  .toList()),
                        ),
                      ],
                    ),
                    Container(
                      height: MediaQuery.of(context).size.height * 0.065,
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
                              children: collectionSummaryEntity
                                      ?.collectionSummaryMetrics
                                      .map((e) {
                                    return Expanded(
                                      child: HomeCollectionSummaryItem(
                                        title: "${e.value} ${e.unit}",
                                        subTitle:
                                            mapToSubTitle(context, e.type),
                                      ),
                                    );
                                  }).toList() ??
                                  [],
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
                          collectionSummaryEntity?.activityDetails ?? [],
                    ),
                  ],
                ),
              ),
            ],
          )
        : SizedBox();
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
      case CollectionSummaryMetricsType.undefined:
        return context.collectionCommonLocalization.undefined;
    }
  }
}
