import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import 'package:flutter/material.dart';
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/record_ptp_mom/presentation/ui/components/record_ptp_date_component_widget.dart";

import "../../../../core/constants/app_constants.dart";
import "components/record_ptp_time_component_widget.dart";

class RecordPtpMomScreen extends StatefulWidget {
  const RecordPtpMomScreen({super.key});

  @override
  State<RecordPtpMomScreen> createState() => _RecordPtpMomScreenState();
}

class _RecordPtpMomScreenState extends State<RecordPtpMomScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.getColor(AppColor.primary_background_white),
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kRecordPtpMomTitle,
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        trailingIcons: <Widget>[
          IconButton(
            icon: Icon(
              FOSIcons.kebab_menu,
              size: Constants.kSize16,
              color: context.getColor(AppColor.primary_dark_grey),
              semanticLabel: "menuIcon",
            ),
            onPressed: () {},
          ),
        ],
        leadingIcon: IconButton(
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: context.getColor(AppColor.primary_dark_grey),
            semanticLabel: "backButton",
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        children: [
          RecordPtpDateComponentWidget(
            numberOfNextCalenderDays: kNextEightDays,
          ),
          RecordPtpTimeComponentWidget(),
          // RecordPtpDateComponentWidget(
          //   numberOfNextCalenderDays: 30,
          // ),
        ],
      ),
    );
  }
}
