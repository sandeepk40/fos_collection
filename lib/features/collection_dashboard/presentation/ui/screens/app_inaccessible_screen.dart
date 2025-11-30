import "package:dls/assets/app_asset.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";

class AppInaccessibleScreen extends StatefulWidget {
  @override
  State<AppInaccessibleScreen> createState() => _AppInaccessibleScreenState();
}

class _AppInaccessibleScreenState extends State<AppInaccessibleScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance
        .addPostFrameCallback((_) => _showForceUpdatePopUp(context));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: Colors.white,
      ),
    );
  }

  void _showForceUpdatePopUp(
    BuildContext buildContext,
  ) {
    showDialog(
      context: buildContext,
      builder: (context) {
        return PopScope(
          onPopInvokedWithResult: (bool didPop, Object? result) async {
            return Future.value(false);
          },
          canPop: false,
          child: DialogBoxWidget(
            image: AppAsset.technical_error,
            title: "App Inaccessible",
            subTitle: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text:
                          "The app is currently inaccessible due to services being down",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: Constants.kSize16,
                          color: context.getColor(AppColor.primary_black)),
                    ),
                  ],
                )),
          ),
        );
      },
      barrierDismissible: false,
    );
  }
}
