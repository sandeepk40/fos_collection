import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

class AssignedApplicationsListsNoDataWidget extends StatelessWidget {
  final String title;
  const AssignedApplicationsListsNoDataWidget(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height - Constants.kSize300,
      child: Padding(
        padding: EdgeInsets.only(
            top: ((MediaQuery.of(context).size.height - Constants.kSize300) /
                2.0)),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: context.getColor(AppColor.primary_black)),
        ),
      ),
    );
  }
}
