import "dart:async";
import "dart:convert";
import "dart:typed_data";

import "package:config/config.dart";
import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/image_view/image_view_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_inappwebview/flutter_inappwebview.dart";

import "../../../../../core/constants/api_config.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../bloc/dynamic_qr_code_bloc.dart";

class DynamicQrCodeWidget extends StatelessWidget {
  Function(String) onSuccessPayment;
  Function(String) onFailurePayment;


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
                    child: InAppWebView(
                      initialUrlRequest: URLRequest(
                          url: Uri.parse(
                              Config.manager.getStringConfig(key: ConfigKeys.collectionDynamicQRCodeUrl)),
                          method: CollectionAppConfig.postMethod,
                          body: Uint8List.fromList(utf8.encode(
                              "${CollectionAppConfig.contractParam}=${state.hpaNumber}&${CollectionAppConfig.mobviParam}=${state.mobileNumber}&${CollectionAppConfig.amountParam}=${state.amount}")),
                          headers: {
                            CollectionAppConfig.contentType:
                                CollectionAppConfig.requestHeaderValue
                          }),
                      onWebViewCreated: (controller) {},
                      onLoadStart: (controller, url) async {
                        debugPrint("Load Start URL: $url");
                      },
                      onLoadStop: (controller, url) async {
                        String urlString = url.toString();
                        if (urlString.contains(CollectionAppConfig
                                .sucessPayemntDynamicQRUrl) ||
                            urlString.contains(
                                CollectionAppConfig.successDynamicQRUrl)) {
                          Navigator.of(context).pop();
                          onSuccessPayment("");
                        } else if (urlString.contains(CollectionAppConfig
                                .failurePayemntDynamicQRUrl) ||
                            urlString.contains(
                                CollectionAppConfig.failureDynamicQRUrl)) {
                          Navigator.of(context).pop();
                          onFailurePayment("");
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
                ]
              ],
            ),
          ),
        );
      },
    );
  }
}
