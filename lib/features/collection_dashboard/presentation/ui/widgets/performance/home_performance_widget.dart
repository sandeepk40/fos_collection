import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../domain/entities/performance/performance_metric_entity.dart";
import "../../../../domain/entities/performance/performance_metric_type.dart";
import "../header_title_widget.dart";
import "home_performance_item.dart";

class HomePerformanceWidget extends StatelessWidget {
  final List<PerformanceMetricEntity> performanceMetricList;

  const HomePerformanceWidget({super.key, required this.performanceMetricList});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          bottom: Constants.kSize12),
      child: Card(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Constants.kSize10),
        ),
        color: context.getColor(AppColor.primary_white),
        child: Padding(
          padding: const EdgeInsets.symmetric(
              vertical: Constants.kPadding12, horizontal: Constants.kPadding20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              HeaderTitleWidget(
                iconData: FOSIcons.increase_arrow_graph,
                title: context.collectionCommonLocalization.performance,
              ),
              Padding(
                padding: const EdgeInsets.only(top: Constants.kPadding12),
                child: GridView.builder(
                  itemCount: performanceMetricList.length,
                  // Replaced by actual list
                  shrinkWrap: true,
                  primary: false,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio: 5,
                    crossAxisCount: 2,
                    mainAxisSpacing: Constants.kSize6,
                    crossAxisSpacing: Constants.kSize6,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    final listItem = performanceMetricList[index];
                    return HomePerformanceItem(
                      title:
                          "${listItem.value.toStringAsFixed(2)}${listItem.unit}",
                      subTitle: mapToSubTitle(context, listItem.type),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String mapToSubTitle(BuildContext context, PerformanceMetricType type) {
    switch (type) {
      case PerformanceMetricType.collectionEfficiency:
        return context.collectionCommonLocalization.collectEfficiency;
      case PerformanceMetricType.cdEfficiency:
        return context.collectionCommonLocalization.cdEfficiency;
      case PerformanceMetricType.forwardFlowCases:
        return context.collectionCommonLocalization.forwardFlow;
      case PerformanceMetricType.is30Plus6MOB:
        return context.collectionCommonLocalization.thirtyPlusSixMOB;
      case PerformanceMetricType.ageing1FFPerf:
        return context.collectionCommonLocalization.ageing1FF;
      case PerformanceMetricType.pnpaCount:
        return context.collectionCommonLocalization.pnPaCountResolution;
      case PerformanceMetricType.nilODToLivePercent:
        return context.collectionCommonLocalization.nilODToLiveCases;
      case PerformanceMetricType.totalAmountCollected:
        return context.collectionCommonLocalization.collected;
      case PerformanceMetricType.bdBook:
        return context.collectionCommonLocalization.bdBooked;
      case PerformanceMetricType.undefined:
        return context.collectionCommonLocalization.undefined;
    }
  }
}
