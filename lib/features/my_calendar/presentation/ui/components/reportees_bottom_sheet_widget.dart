import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/radiobutton/radio_button_widget.dart";
import "package:flutter/material.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/repostee_details_entity.dart";

class ReposteesBottomSheetWidget extends StatelessWidget {
  ReposteesBottomSheetWidget(
      {Key? key,
      required this.reporteeDetails,
      this.viewCalendar,
      this.selectedReportee})
      : super(key: key);

  final List<ReporteeDetailsEntity> reporteeDetails;
  ReporteeDetailsEntity? selectedReportee;
  Function(ReporteeDetailsEntity?)? viewCalendar;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: context.getColor(AppColor.primary_white),
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(Constants.kBorderRadius10),
              topLeft: Radius.circular(Constants.kBorderRadius10))),
      child: Padding(
        padding: const EdgeInsets.all(Constants.kPadding20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.dispositionAndDepositionLocalization
                        .selectOneToViewTheirCalendar,
                    style: AppFonts.georamaSemiBold16,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    FOSIcons.close,
                    color: context.getColor(AppColor.primary_dark_grey),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                )
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                child: RadioButtonWidget(
                  optionsList: reporteeDetails
                      .map((item) =>
                          item.name ??
                          context.dispositionAndDepositionLocalization
                              .myCalendarText)
                      .toList(),
                  isColumn: true,
                  onOptionSelected: (name) {
                    if (name ==
                        context.dispositionAndDepositionLocalization
                            .myCalendarText) {
                      selectedReportee = reporteeDetails.first;
                    } else {
                      selectedReportee = reporteeDetails
                          .where((element) => element.name == name)
                          .first;
                    }
                  },
                  selectedOption: selectedReportee?.name ??
                      context
                          .dispositionAndDepositionLocalization.myCalendarText,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                  // left: Constants.kSize10,
                  // right: Constants.kSize10,
                  top: Constants.kSize10,
                  bottom: Constants.kSize20),
              child: Divider(
                color: context.getColor(AppColor.primary_light_grey1),
                thickness: Constants.kSize0_5,
                height: Constants.kSize0_5,
              ),
            ),
            FilledButtonWidget(
              onButtonPress: () {
                viewCalendar?.call(selectedReportee);
              },
              title: context.dispositionAndDepositionLocalization.viewCalendar,
            )
          ],
        ),
      ),
    );
  }
}
