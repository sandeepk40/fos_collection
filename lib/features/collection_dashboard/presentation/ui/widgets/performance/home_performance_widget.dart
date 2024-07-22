import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/extensions/dashboard_item_format_extension.dart";
import "../../../../../../core/utils/fos_number_formatter.dart";
import "../../../../../common/master_config.dart";
import "../../../../domain/entities/performance/performance_metric_entity.dart";
import "../header_title_widget.dart";
import "home_performance_item.dart";

class HomePerformanceWidget extends StatelessWidget {
  final List<PerformanceMetricEntity> performanceMetricList;
  final bool isSuperVisor;
  final bool isOnline;
  final void Function()? onGoActionTapped;

  const HomePerformanceWidget({
    super.key,
    required this.performanceMetricList,
    bool? isSuperVisor,
    required this.isOnline,
    this.onGoActionTapped,
  }) : isSuperVisor = isSuperVisor ?? false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Constants.kSize12),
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
                iconData: FOSIcons.performance_icon,
                trailingIconData:
                    (isSuperVisor && isOnline) ? FOSIcons.arrow_icon : null,
                title: context.collectionCommonLocalization.performance,
                onGoActionTapped: onGoActionTapped,
              ),
              Padding(
                padding: const EdgeInsets.only(top: Constants.kPadding12),
                child: GridView.builder(
                  itemCount: performanceMetricList.length,
                  // Replaced by actual list
                  shrinkWrap: true,
                  primary: false,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    childAspectRatio:
                        performanceMetricList.length == 6 ? 1.7 : 4,
                    crossAxisCount: performanceMetricList.length == 6 ? 3 : 2,
                    mainAxisSpacing: Constants.kSize6,
                    crossAxisSpacing: Constants.kSize6,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    final listItem = performanceMetricList[index];
                    return HomePerformanceItem(
                      title: _formatValue(listItem),
                      subTitle: listItem.title ?? "",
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

  String _formatValue(PerformanceMetricEntity performanceMetricEntity) {
    switch (performanceMetricEntity.format) {
      case DashboardItemFormat.amount:
        return "${FosNumberFormatter.formatAmount(performanceMetricEntity.value, symbol: "${performanceMetricEntity.format.applyTo()}")}";

      default:
        return performanceMetricEntity.format
            .applyTo(value: performanceMetricEntity.value.toStringAsFixed(2));
    }
  }
}
