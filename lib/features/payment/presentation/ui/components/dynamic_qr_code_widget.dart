import "dart:convert";
import "dart:typed_data";
import "package:config/config.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:webview_flutter/webview_flutter.dart";
import "../../../../../core/constants/api_config.dart";
import "../../bloc/dynamic_qr_code_bloc.dart";

class DynamicQrCodeWidget extends StatelessWidget {
  final Function(String) onSuccessPayment;
  final Function(String) onFailurePayment;

  DynamicQrCodeWidget(
      {Key? key,
      required this.onSuccessPayment,
      required this.onFailurePayment})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DynamicQrCodeBloc, DynamicQrCodeDataState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
              color: context.getColor(AppColor.primary_white),
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(Constants.kBorderRadius10),
                  topLeft: Radius.circular(Constants.kBorderRadius10))),
          child: Padding(
            padding: const EdgeInsets.only(
                top: Constants.kPadding10,
                left: Constants.kPadding10,
                right: Constants.kPadding10),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    icon: Icon(
                      FOSIcons.close,
                      color: context.getColor(AppColor.primary_dark_grey),
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                if (state.dynamicQrCodeStatus ==
                    DynamicQrCodeStatus.loaded) ...[
                  Flexible(
                      child: DynamicQRWebViewWidget(
                    onSuccessPayment: (value) {
                      onSuccessPayment(value);
                    },
                    onFailurePayment: (value) {
                      onFailurePayment(value);
                    },
                    hpaNumber: state.hpaNumber,
                    mobileNumber: state.mobileNumber,
                    amount: state.amount,
                  )),
                ]
              ],
            ),
          ),
        );
      },
    );
  }
}

class DynamicQRWebViewWidget extends StatefulWidget {
  DynamicQRWebViewWidget(
      {super.key,
      required this.onSuccessPayment,
      required this.onFailurePayment,
      this.hpaNumber,
      this.mobileNumber,
      this.amount});
  final String? hpaNumber;
  final String? mobileNumber;
  final String? amount;
  final Function(String) onSuccessPayment;
  final Function(String) onFailurePayment;

  @override
  State<DynamicQRWebViewWidget> createState() => _NewWebViewState();
}

class _NewWebViewState extends State<DynamicQRWebViewWidget> {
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
                    .contains(CollectionAppConfig.sucessPayemntDynamicQRUrl) ||
                urlString.contains(CollectionAppConfig.successDynamicQRUrl)) {
              Navigator.of(context).pop();
              widget.onSuccessPayment("");
            } else if (urlString
                    .contains(CollectionAppConfig.failurePayemntDynamicQRUrl) ||
                urlString.contains(CollectionAppConfig.failureDynamicQRUrl)) {
              Navigator.of(context).pop();
              widget.onFailurePayment("");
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
        Uri.parse(Config.manager
            .getStringConfig(key: ConfigKeys.collectionDynamicQRCodeUrl)),
        method: LoadRequestMethod.post,
        body: Uint8List.fromList(utf8.encode(
            "${CollectionAppConfig.contractParam}=${widget.hpaNumber}&${CollectionAppConfig.mobviParam}=${widget.mobileNumber}&${CollectionAppConfig.amountParam}=${widget.amount}")),
        headers: {
          CollectionAppConfig.contentType:
              CollectionAppConfig.requestHeaderValue
        },
      );
  }

  @override
  Widget build(BuildContext context) {
    return WebViewWidget(controller: _controller);
  }
}
