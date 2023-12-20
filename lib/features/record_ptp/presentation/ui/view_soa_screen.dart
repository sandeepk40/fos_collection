import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../common/soa/component/widget/soa_screen.dart";

class ViewSOAScreen extends StatelessWidget {
  const ViewSOAScreen({super.key, this.contractNo, this.empCode});
  final String? contractNo;
  final String? empCode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          kSOA,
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
      body: SOAWidget(
        contractNo: contractNo,
        empCode: empCode,
      ),
    );
  }
}
