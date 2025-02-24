import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/secure_screen_helper.dart";
import "../../../../common/soa/component/widget/soa_widget.dart";

class ViewSOAScreen extends StatefulWidget {
  final String? contractNo;
  final String? empCode;
  final String? webViewUrl;
  final String contractType;

  const ViewSOAScreen(
      {super.key,
      this.contractNo,
      this.empCode,
      this.webViewUrl,
      required this.contractType});

  @override
  State<StatefulWidget> createState() => ViewSOAScreenState(
      contractNo: contractNo, empCode: empCode, contractType: contractType);
}

class ViewSOAScreenState extends State<ViewSOAScreen> {
  ViewSOAScreenState(
      {this.contractNo, this.empCode, required this.contractType});

  final String? contractNo;
  final String? empCode;
  final String contractType;

  @override
  void initState() {
    super.initState();
    SecureScreenHelper.instance.enable();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarFullScreenWidget(
        titleWidget: Text(
          context.allocatedAccountLocalization.soaText,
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
        webViewUrl: widget.webViewUrl,
        contractType: widget.contractType,
      ),
    );
  }

  @override
  void dispose() {
    SecureScreenHelper.instance.disable();
    super.dispose();
  }
}
