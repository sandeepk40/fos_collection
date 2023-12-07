import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/widgets/drop_down/drop_down_widget.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";

class HelpDescForm extends StatefulWidget {
  final Function(String? searchText)? onClickSearchIcon;
  HelpDescForm({Key? key, this.onClickSearchIcon}) : super(key: key);

  @override
  State<HelpDescForm> createState() => HelpDescFormState();
}

class HelpDescFormState extends State<HelpDescForm> {

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

      ],
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
