import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import 'package:flutter/material.dart';

import "../../../../../core/constants/app_colors.dart";
import "../../../../../core/constants/app_strings.dart";

class FcCaptureOptionsWidget extends StatefulWidget {
  final List<String> listOptions;
  final Function(String) onOptionSelection;

  const FcCaptureOptionsWidget(
      {super.key, required this.listOptions, required this.onOptionSelection});

  @override
  State<FcCaptureOptionsWidget> createState() => _CaptureOptionsWidgetState();
}

class _CaptureOptionsWidgetState extends State<FcCaptureOptionsWidget> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(Constants.kPadding20),
        child: Wrap(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        kChooseImageSourceNumber,
                        style: AppFonts.georamaSemiBold16,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    //FOSIcons.close,
                    FOSIcons.cancel,
                    color: context.getColor(AppColor.primary_dark_grey),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(
                  top: Constants.kSize10, bottom: Constants.kSize20),
              child: Divider(
                thickness: 1,
                color: kLightGreyColor,
              ),
            ),
            ListView.separated(
              separatorBuilder: (BuildContext context, int index) {
                return SizedBox();
              },
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                    onTap: () {
                      selectedOption(index, context);
                    },
                    child: ListTile(title: Text(widget.listOptions[index])));
              },
              shrinkWrap: true,
              // physics: NeverScrollableScrollPhysics(),
              itemCount: widget.listOptions.length,
            )
          ],
        ),
      ),
    );
  }

  void selectedOption(int index, BuildContext buildContext) {
    widget.onOptionSelection.call(widget.listOptions[index]);
    Navigator.of(buildContext).pop();
  }
}
