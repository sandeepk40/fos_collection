import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../core/components/custom_radio_button.dart";
import "../../../domain/entities/repostee_details_entity.dart";

class ReporteeDetailWidget extends StatelessWidget {
  ReporteeDetailsEntity reporteeDetailsEntity;

  ReporteeDetailWidget({Key? key, required this.reporteeDetailsEntity})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomRadioButton(
      actualValue: reporteeDetailsEntity.name,
      label: reporteeDetailsEntity.name,
      fontSize: Constants.kSize16,
      group: "Kritika",
      radioColor: reporteeDetailsEntity.isSelected ?? false
          ? context.getColor(AppColor.secondary_blue)
          : context.getColor(AppColor.primary_black),
      textColor: context.getColor(AppColor.primary_black),
      onPressed: () => {},
    );
  }
}
