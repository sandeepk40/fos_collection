import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../header_title_widget.dart";
import "home_my_tasks_item.dart";

class HomeMyTasksWidget extends StatelessWidget {
  HomeMyTasksWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.only(
                  top: Constants.kSize8, bottom: Constants.kSize12),
              child: HeaderTitleWidget(
                iconData: FOSIcons.assignment,
                title: context.collectionCommonLocalization.myTasks,
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.11,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                itemBuilder: (context, index) {
                  double opacity = (1.0 - 0.2 * index) < 0 ? 0 : (1.0 - 0.2 * index);
                  return HomeMyTasksItem(
                    constraints: constraints,
                    tileColor: context.getColor(AppColor.primary_light_red1).withOpacity(opacity),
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
