import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../core/utils/secure_screen_helper.dart";
import "../../../../common/soa/component/widget/soa_widget.dart";
import "../bloc/record_ptp_bloc.dart";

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
    SecureScreenHelper.instance.enable();
    super.initState();
  }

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
      body: Column(
        children: [
          Expanded(
            child: SOAWidget(
              contractNo: contractNo,
              empCode: empCode,
              contractType: widget.contractNo ?? "",
              webViewUrl: widget.webViewUrl,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
                left: Constants.kPadding20,
                right: Constants.kPadding20,
                bottom: Constants.kPadding20),
            child: FilledButtonWidget(
              onButtonPress: () {
                BlocProvider.of<RecordPtpBloc>(context)
                    .add(RecordPtpFieldSubmitEvent());
                Navigator.pop(context);
              },
              title: context.collectionCommonLocalization.submitText,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    SecureScreenHelper.instance.disable();
    super.dispose();
  }
}
