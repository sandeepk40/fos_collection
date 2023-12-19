import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:fos_collection/core/constants/app_strings.dart";

class ViewSOAScreen extends StatelessWidget {
  const ViewSOAScreen({super.key, this.submitButtonTapped});
  final Function? submitButtonTapped;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          "SOA",
          style: AppFonts.georamaMedium16,
        ),
        centerTitle: false,
        automaticallyImplyLeading: false,
        leadingIcon: IconButton(
          key: ValueKey("k_back_button"),
          icon: Icon(
            FOSIcons.back_icon,
            size: Constants.kSize16,
            color: Colors.black,
            semanticLabel: "backButton",
          ),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SizedBox(),
          ),
          Padding(
            padding: const EdgeInsets.only(
                left: Constants.kPadding20,
                right: Constants.kPadding20,
                bottom: Constants.kPadding20),
            child: FilledButtonWidget(
              onButtonPress: () {
                submitButtonTapped!();
              },
              title: kSubmit,
            ),
          ),
        ],
      ),
    );
  }
}
