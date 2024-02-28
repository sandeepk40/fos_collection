import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/cards/amount_formatter_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/extensions/dashboard_item_format_extension.dart";
import "../../../../../../core/utils/fos_number_formatter.dart";
import "../../../../../common/master_config.dart";
import "../../../../domain/entities/my_task/my_task_entity.dart";
import "../../../../domain/entities/my_task/my_task_type.dart";

class HomeMyTasksItem extends StatelessWidget {
  final BoxConstraints constraints;
  final MyTaskEntity myTaskEntity;
  final int index;
  final Function(MyTaskType) onItemSelected;

  HomeMyTasksItem({
    super.key,
    required this.constraints,
    required this.index,
    required this.myTaskEntity,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Card(
        color: context
            .getColor(AppColor.primary_light_red1)
            .withOpacity(_getColorOpacity(index)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Constants.kSize8),
        ),
        child: SizedBox(
          width: ((constraints.maxWidth - Constants.kSize30) / 3.5),
          child: Card(
              clipBehavior: Clip.antiAliasWithSaveLayer,
              elevation: 1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(Constants.kSize8),
              ),
              color: context.getColor(AppColor.primary_white),
              margin: EdgeInsets.only(bottom: Constants.kSize5),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Constants.kSize6, vertical: Constants.kSize8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _formatValue(myTaskEntity),
                      style: TextStyle(
                          fontSize: Constants.kSize14,
                          fontWeight: FontWeight.w700,
                          color: (myTaskEntity.value == 0.0)
                              ? context.getColor(AppColor.primary_disabled_grey)
                              : context.getColor(AppColor.primary_dark_grey)),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: Constants.kSize2),
                        child: Text(
                          myTaskEntity.title ?? "",
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: Constants.kSize12,
                              fontWeight: FontWeight.w400,
                              color: myTaskEntity.value == 0.0
                                  ? context
                                      .getColor(AppColor.primary_disabled_grey)
                                  : context
                                      .getColor(AppColor.primary_dark_grey)),
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ),
      ),
      onTap: () {
        if (myTaskEntity.value != 0.0) {
          onItemSelected(myTaskEntity.taskType);
        }
      },
    );
  }

  String _formatValue(MyTaskEntity myTasksEntityList) {
    switch (myTasksEntityList.format) {
      case DashboardItemFormat.amount:
        return "${FosNumberFormatter.formatAmount(myTasksEntityList.value, symbol: "${myTasksEntityList.format.applyTo()}")}";

      default:
        return myTasksEntityList.format.applyTo(
            value:
                myTasksEntityList.value.toStringAsFixed(0).toAmountWithCommas);
    }
  }

  double _getColorOpacity(int index) {
    double opacity = (1.0 - 0.2 * index) < 0 ? 0 : (1.0 - 0.2 * index);
    return opacity;
  }
}
