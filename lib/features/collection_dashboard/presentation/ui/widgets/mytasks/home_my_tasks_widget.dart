import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../domain/entities/my_task/my_task_entity.dart";
import "../../../../domain/entities/my_task/my_task_type.dart";
import "../header_title_widget.dart";
import "home_my_tasks_item.dart";

class HomeMyTasksWidget extends StatelessWidget {
  final List<MyTaskEntity> myTasksEntityList;
  final Function(MyTaskType) onItemSelected;

  HomeMyTasksWidget(
      {super.key,
      required this.myTasksEntityList,
      required this.onItemSelected});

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
                  return HomeMyTasksItem(
                    myTaskEntity: myTasksEntityList[index],
                    index: index,
                    constraints: constraints,
                    onItemSelected: (taskType) {
                      onItemSelected(taskType);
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
}
