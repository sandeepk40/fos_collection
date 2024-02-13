import "dart:convert";
import "dart:typed_data";
import "package:config/config.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_inappwebview/flutter_inappwebview.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../ptp_disposition_constants.dart";
import "../bloc/soa_bloc.dart";
import "../bloc/soa_event.dart";
import "../bloc/soa_state.dart";
import "../soa_constants.dart";
import 'package:flutter_pdfview/flutter_pdfview.dart';

class SOAWidget extends StatelessWidget {
  const SOAWidget({super.key, this.contractNo, this.empCode});
  final String? contractNo;
  final String? empCode;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SOABloc, SOADataState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Stack(
          children: [
            Column(
              children: [
                if (state.status == SOAStatus.initial ||
                    state.status == SOAStatus.failure) ...[
                  Expanded(
                    child: InAppWebView(
                      initialUrlRequest: URLRequest(
                          url: Uri.parse(Config.manager.getStringConfig(
                              key: ConfigKeys.collectionSOAUrl)),
                          method: SOAConstants.kPostMethod,
                          body: Uint8List.fromList(
                            utf8.encode(
                                "${SOAConstants.kContractNoKey}=${contractNo}&${SOAConstants.kEmpcodeKey}=${empCode}&${SOAConstants.kFromDateKey}=${DateTimeHelper.getDateddMMMyyyyFormat(DateTime.now())}&${SOAConstants.kAppnNoKey}=${SOAConstants.kAppNoValue}&${SOAConstants.kSignatureKey}=${SOAConstants.kAppSignatureValue}"),
                          ),
                          headers: {
                            SOAConstants.kSoaWebRequestHeaderKey:
                                SOAConstants.kSoaWebRequestHeaderValue
                          }),
                      onWebViewCreated: (controller) {},
                      onLoadStart: (controller, url) async {
                        debugPrint("Load Start URL: $url");
                      },
                      onLoadStop: (controller, url) async {
                        String urlString = url.toString();
                        if (urlString
                            .contains(PtpConfig.viewSOASuccessFileName)) {
                          debugPrint("Load Stop URL: $url");
                          context.read<SOABloc>().add(
                                GetSOADetailsEvent(
                                  contractNo: contractNo,
                                  empCode: empCode,
                                ),
                              );
                        } else if (urlString
                                .contains(PtpConfig.viewSOAContractNotExist) ||
                            urlString
                                .contains(PtpConfig.viewSOAUnderMaintenance)) {
                          context.read<SOABloc>().add(NoContractExitEvent());
                        }
                      },
                      onLoadError: (controller, url, code, message) async {
                        debugPrint("onLoadError: $url$code$message");
                      },
                      onFindResultReceived:
                          (controller, value, newValue, status) async {
                        debugPrint(
                            "onFindResultReceivedL: $status$newValue$value");
                      },
                    ),
                  ),
                ],
                if (state.status == SOAStatus.success) ...[
                  Expanded(
                    child: PDFView(
                      filePath: state.filePath ?? "",
                      enableSwipe: true,
                      swipeHorizontal: false,
                      autoSpacing: true,
                      pageFling: true,
                      pageSnap: true,
                      defaultPage: 0,
                      fitPolicy: FitPolicy.BOTH,
                      preventLinkNavigation:
                          false, // if set to true the link is handled in flutter
                      onRender: (_pages) {},
                      onError: (error) {
                        debugPrint(error.toString());
                      },
                      onPageError: (page, error) {
                        debugPrint('$page: ${error.toString()}');
                      },
                      onViewCreated: (PDFViewController pdfViewController) {
                        //_controller.complete(pdfViewController);
                      },
                      onLinkHandler: (String? uri) {},
                      onPageChanged: (int? page, int? total) {
                        debugPrint('page change: $page/$total');
                      },
                    ),
                  ),
                ],
              ],
            ),
            if (state.status == SOAStatus.initial) ...[
              Container(
                key: ValueKey("k_showLoader_ImageViewWidget"),
                color: Colors.transparent,
                child: Center(
                  child: ImageViewWidget(
                    asset: AppAsset.circular_loader,
                    height: Constants.kSize60,
                    width: Constants.kSize60,
                  ),
                ),
              )
            ],
          ],
        );
      },
    );
  }
}
