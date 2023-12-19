
import "dart:convert";
import "dart:io";
import "dart:typed_data";

import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:flutter/material.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_inappwebview/flutter_inappwebview.dart";
import "package:path_provider/path_provider.dart";
import "../../../../core/constants/app_strings.dart";
import "../bloc/ptp_soa_bloc.dart";
import "../../../../core/utils/date_time_helper.dart";


class ViewSOAScreen extends StatefulWidget {
  final String? contractNo;
  final String? empCode;
  final Function? submitButtonTapped;
  ViewSOAScreen({required this.contractNo,
    required this.empCode,this.submitButtonTapped});
  @override
  _ViewSOAScreen createState() => _ViewSOAScreen();
}
class _ViewSOAScreen extends State<ViewSOAScreen> {

    late InAppWebViewController webViewController;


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
          BlocConsumer<PtpSOABloc, PtpSOAState>(
            listener: (context, state) {
              if(state is SoaLoaded){
                _loadPdf(state.soaModel.image);
              }
              },

builder:(context, state) {
                return Expanded(
                  child: InAppWebView(
                    initialUrlRequest: URLRequest(
                        url: Uri.parse(
                            "https://commonwebapp.mahindrafs.com/SOA_Mobile/SOA_Mobile/GenSOA"),
                        method: "POST",
                        body: Uint8List.fromList(utf8.encode(
                            "contractNo=${widget.contractNo}&empcode=${widget
                                .empCode}&fromDate=${DateTimeHelper.changeDateFormatRecordPtp(DateTime.now())}"
                                "&appn_no=81675039015&signature=HRFhBomVNSPA1UNqB+d4LHSqyh8=")),
                        headers: {
                          "Content-Type": "application/x-www-form-urlencoded"
                        }
                    ),
                    onWebViewCreated: (controller) {
                      webViewController=controller;
                      context.read<PtpSOABloc>().add(GetSOADetailsEvent(
                          contractNo: widget.contractNo,
                          empCode: widget.empCode,
                          date: DateTimeHelper.changeDateFormatRecordPtp(
                              DateTime.now())));
                    },
                  ),

                );
              }
          ),
          Padding(
            padding: const EdgeInsets.only(
                left: Constants.kPadding20,
                right: Constants.kPadding20,
                bottom: Constants.kPadding20),
            child: FilledButtonWidget(
              onButtonPress: () {
                widget.submitButtonTapped!();
              },
              title: kSubmit,
            ),
          ),
        ],
      ),
    );
  }
  Future<void> _loadPdf(String imageData) async {

    // Uint8List bytes = base64.decode(imageData);
    // String dir = (await getApplicationDocumentsDirectory()).path;
    // File file = File(("$dir/" + DateTime.now().millisecondsSinceEpoch.toString() + '.pdf') as List<Object>);
    // await file.writeAsBytes(bytes);

      var bytes = base64Decode(imageData);
      final output = await getTemporaryDirectory();
      final file = File("${output.path}/example.pdf");
      await file.writeAsBytes(bytes.buffer.asUint8List());
      await webViewController.loadFile(assetFilePath: "${output.path}/example.pdf");
  }

}
