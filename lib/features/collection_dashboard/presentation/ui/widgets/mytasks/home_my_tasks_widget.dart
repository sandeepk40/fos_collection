import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/cards/amount_formatter_extension.dart";
import "package:flutter/material.dart";

import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/fos_number_formatter.dart";
import "../../../../domain/entities/my_task/my_task_entity.dart";
import "../../../../domain/entities/my_task/my_task_type.dart";
import "../../../../../accounts/allocated_accounts/filter_type.dart";
import "../../../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_actions.dart";
import "../../../../../accounts/allocated_accounts/presentation/ui/allocated_accounts_screen.dart";
import "../../../../domain/entities/my_task_entity.dart";
import "../header_title_widget.dart";
import "home_my_tasks_item.dart";

class HomeMyTasksWidget extends StatelessWidget {
  final List<MyTaskEntity> myTasksEntityList;
  final Function(MyTaskType) onItemSelected;

  HomeMyTasksWidget({super.key, required this.myTasksEntityList, required this.onItemSelected});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.only(
                  top: Constants.kPadding12, bottom: Constants.kSize12),
              child: HeaderTitleWidget(
                iconData: FOSIcons.pending_actions,
                title: context.collectionCommonLocalization.myTasks,
              ),
            ),
            SizedBox(
              height: Constants.kSize88,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: myTasksEntityList.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    child: HomeMyTasksItem(
                      title:
                      "${FosNumberFormatter.compactCurrency(myTasksEntityList[index].value, symbol: "${myTasksEntityList[index].unit}")}",
                      subTitle:
                      mapToSubTitle(context, myTasksEntityList[index].type),
                      constraints: constraints,
                      tileColor: context
                          .getColor(AppColor.primary_light_red1)
                          .withOpacity(_getColorOpacity(index)),
                    ),
                    onTap: (){
                      onItemSelected(myTasksEntityList[index].type);
                    },
                  );
                },
              ),
            ),
          ],
        );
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
