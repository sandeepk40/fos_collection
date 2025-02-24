import "dart:convert";
import "dart:typed_data";
import "package:config/config.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:webview_flutter/webview_flutter.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../master_config.dart";
import "../bloc/soa_bloc.dart";
import "../bloc/soa_event.dart";
import "../bloc/soa_state.dart";
import "../soa_constants.dart";
import "package:flutter_pdfview/flutter_pdfview.dart";

class SOAWidget extends StatefulWidget {
  SOAWidget(
      {super.key,
      this.contractNo,
      this.empCode,
      this.webViewUrl,
      required this.contractType});
  final String? contractNo;
  final String? empCode;
  final String? webViewUrl;
  final String contractType;

  @override
  State<SOAWidget> createState() => _SOAWidgetState();
}

class _SOAWidgetState extends State<SOAWidget> {
  @override
  void initState() {
    super.initState();
    context.read<SOABloc>().add(
          SetUpSOAEvent(
              contractType: widget.contractType,
              contractNo: widget.contractNo ?? "",
              empCode: widget.empCode ?? ""),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SOABloc, SOADataState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Stack(
          children: [
            Column(
              children: [
                if (state.status == SOAStatus.autofinInitial ||
                    state.status == SOAStatus.failure) ...[
                  Expanded(
                      child: SOAWebViewWidget(
                    contractNo: widget.contractNo,
                    empCode: widget.empCode,
                    webViewUrl: widget.webViewUrl,
                  )),
                ],
                if (state.status == SOAStatus.success) ...[
                  Expanded(
                    child: state.filePath?.isEmpty == true
                        ? Center(
                            child: Text(
                              kUnableToFetchPDF,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontSize: Constants.kSize16,
                                    fontWeight: FontWeight.bold,
                                    color: context.getColor(
                                      AppColor.primary_dark_grey,
                                    ),
                                  ),
                            ),
                          )
                        : PDFView(
                            filePath: state.filePath ?? "",
                            fitPolicy: FitPolicy.BOTH,
                            onRender: (_) {},
                            onError: (error) {
                              debugPrint(error.toString());
                            },
                            onPageError: (page, error) {
                              debugPrint("$page: ${error.toString()}");
                            },
                            onViewCreated:
                                (PDFViewController pdfViewController) {
                              //_controller.complete(pdfViewController);
                            },
                            onLinkHandler: (String? uri) {},
                            onPageChanged: (int? page, int? total) {
                              debugPrint("page change: $page/$total");
                            },
                          ),
                  ),
                ],
              ],
            ),
            if (state.status == SOAStatus.loading) ...[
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

class SOAWebViewWidget extends StatefulWidget {
  const SOAWebViewWidget(
      {super.key, this.contractNo, this.empCode, this.webViewUrl = ""});
  final String? contractNo;
  final String? empCode;
  final String? webViewUrl;
  @override
  State<SOAWebViewWidget> createState() => _NewWebViewState();
}

class _NewWebViewState extends State<SOAWebViewWidget> {
  late WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = _createWebView();
  }

  WebViewController _createWebView() {
    return WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            debugPrint("pageStarted:$url");
          },
          onPageFinished: (String url) {
            String urlString = url;
            if (urlString
                .contains(MasterConfig.dataConfig.viewSOASuccessFileName)) {
              debugPrint("Load Stop URL: $url");
              context.read<SOABloc>().add(
                    GetSOADetailsEvent(
                      contractNo: widget.contractNo,
                      empCode: widget.empCode,
                    ),
                  );
            } else if (urlString.contains(
                    MasterConfig.dataConfig.viewSOAContractNotExist) ||
                urlString.contains(
                    MasterConfig.dataConfig.viewSOAUnderMaintenance)) {
              context.read<SOABloc>().add(NoContractExitEvent());
            }
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint("error:${error.toString()}");
          },
          onNavigationRequest: (NavigationRequest request) {
            return NavigationDecision.navigate;
          },
          onUrlChange: (UrlChange change) {},
        ),
      )
      ..loadRequest(
        Uri.parse(_getUri()),
        method: LoadRequestMethod.post,
        body: Uint8List.fromList(
          utf8.encode(
              "${SOAConstants.kContractNoKey}=${widget.contractNo}&${SOAConstants.kEmpcodeKey}=${widget.empCode}&${SOAConstants.kFromDateKey}=${DateTimeHelper.getDateddMMMyyyyFormat(DateTime.now())}&${SOAConstants.kAppnNoKey}=${SOAConstants.kAppNoValue}&${SOAConstants.kSignatureKey}=${SOAConstants.kAppSignatureValue}"),
        ),
        headers: {
          SOAConstants.kSoaWebRequestHeaderKey:
              SOAConstants.kSoaWebRequestHeaderValue
        },
      );
  }

  String _getUri() {
    return Config.manager
            .getStringConfig(key: ConfigKeys.collectionSOAUrl)
            .isNotEmpty
        ? Config.manager.getStringConfig(key: ConfigKeys.collectionSOAUrl)
        : widget.webViewUrl ?? "";
  }

  @override
  Widget build(BuildContext context) {
    return WebViewWidget(controller: _controller);
  }
}
