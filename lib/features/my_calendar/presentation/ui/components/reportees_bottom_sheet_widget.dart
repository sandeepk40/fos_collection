import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/my_calendar/presentation/ui/components/reportee_detail_widget.dart";

import "../../../../../core/constants/app_colors.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/repostee_details_entity.dart";

class ReposteesBottomSheetWidget extends StatelessWidget {
  ReposteesBottomSheetWidget(
      {Key? key, required this.reporteeDetails, this.onTapReportee})
      : super(key: key);

  final List<ReporteeDetailsEntity> reporteeDetails;
  Function(ReporteeDetailsEntity, int)? onTapReportee;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
              color: context.getColor(AppColor.primary_white),
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(Constants.kBorderRadius10),
                  topLeft: Radius.circular(Constants.kBorderRadius10))),
          child: Padding(
            padding: const EdgeInsets.all(Constants.kPadding20),
            child: Wrap(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        context.dispositionAndDepositionLocalization
                            .myCalendarText,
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
                Column(
                  children: [
                    ListView.builder(
                      // physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return ReporteeDetailWidget(
                          reporteeDetailsEntity: reporteeDetails[index],
                        );
                      },
                      shrinkWrap: true,
                      itemCount: reporteeDetails.length,
                    ),
                    SizedBox(
                      height: Constants.kSize50,
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
            left: Constants.kSize20,
            right: Constants.kSize20,
            bottom: 0,
            child: FilledButtonWidget(
              onButtonPress: () {},
              title:
              context.dispositionAndDepositionLocalization.myCalendarText,
            )),
      ],
    );
  }
}
