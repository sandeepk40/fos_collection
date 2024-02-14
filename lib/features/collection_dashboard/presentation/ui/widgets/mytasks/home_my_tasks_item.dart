import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/cards/amount_formatter_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/fos_number_formatter.dart";
import "../../../../domain/entities/my_task/my_task_entity.dart";
import "../../../../domain/entities/my_task/my_task_type.dart";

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
                          mapToSubTitle(context, myTaskEntity.type),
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
          onItemSelected(myTaskEntity.type);
        }
      },
    );
  }

  String _formatValue(MyTaskEntity myTasksEntityList) {
    switch (myTasksEntityList.type) {
      case MyTaskType.cashTobeDepositied:
        return "${FosNumberFormatter.formatAmount(myTasksEntityList.value, symbol: "${myTasksEntityList.unit}")}";

      default:
        return myTasksEntityList.value.toStringAsFixed(0).toAmountWithCommas;
    }
  }

  double _getColorOpacity(int index) {
    double opacity = (1.0 - 0.2 * index) < 0 ? 0 : (1.0 - 0.2 * index);
    return opacity;
  }

  String mapToSubTitle(BuildContext context, MyTaskType type) {
    switch (type) {
      case MyTaskType.casesToday:
        return context.collectionCommonLocalization.casesToday;
      case MyTaskType.cashTobeDepositied:
        return context.collectionCommonLocalization.cashTobeDeposited;
      case MyTaskType.ffContracts:
        return context.collectionCommonLocalization.ffContracts;
      case MyTaskType.is30Plus6MOBContracts:
        return context.collectionCommonLocalization.thirtyPlus6mobContracts;
      case MyTaskType.lastPlusCurrentMonthUnpaid:
        return context.collectionCommonLocalization.lastCurrentMonthUnpaid;
      case MyTaskType.ageing1FF:
        return context.collectionCommonLocalization.ageing1FF;
      case MyTaskType.ageing3FF:
        return context.collectionCommonLocalization.ageing3FF;
      case MyTaskType.stage3Contracts:
        return context.collectionCommonLocalization.stage3Contracts;
      case MyTaskType.is3PlusBrokenPTP:
        return context.collectionCommonLocalization.threeBrokenPtp;
      case MyTaskType.ageing2FF:
        return context.collectionCommonLocalization.ageing2FF;
      case MyTaskType.unpaidCCcases:
        return context.collectionCommonLocalization.unpaidCCCases;
      case MyTaskType.ageing4to12FF:
        return context.collectionCommonLocalization.ageing4to12FF;
      case MyTaskType.fiAssigned:
        return context.collectionCommonLocalization.fiAssigned;
      case MyTaskType.repoStock:
        return context.collectionCommonLocalization.repoStock;
      case MyTaskType.undefined:
        return context.collectionCommonLocalization.undefined;
    }
  }
}
