import "dart:convert";
import "dart:typed_data";

import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter_inappwebview/flutter_inappwebview.dart";
import "package:fos_collection/core/constants/app_strings.dart";

class ViewSOAScreen extends StatelessWidget {
  const ViewSOAScreen({
    Key? key,
    this.submitButtonTapped,
    required this.contractNo,
    required this.empCode,
  }) : super(key: key);
  final Function? submitButtonTapped;
  final String? contractNo;
  final String? empCode;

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
            child: InAppWebView(
              initialUrlRequest: URLRequest(
                  url: Uri.parse("https://commonwebapp.mahindrafs.com/SOA_Mobile/SOA_Mobile/GenSOA"),
                  method: 'POST',
                  body: Uint8List.fromList(utf8.encode("contractNo=${this.contractNo}&empcode=${this.empCode}&fromDate=10-12-2023"
                      "&appn_no=81675039015&signature=HRFhBomVNSPA1UNqB+d4LHSqyh8=")),
                  headers: {
                    'Content-Type': 'application/x-www-form-urlencoded'
                  }
              ),
              onWebViewCreated: (controller) {
                                                 
              },
            ),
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
