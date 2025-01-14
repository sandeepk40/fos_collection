import "package:dls/assets/app_asset.dart";
import "package:dls/assets/app_assets.dart";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_colors.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter/widgets.dart";
import "package:localization/localization.dart";

import "../../features/widgets/custom_dialog_box_widget.dart";
import "../constants/app_constants.dart";
import "../extensions/collection_localization_extension.dart";

class AddContactDialogHelper {
  static void showPopupForSuccessPrimaryNumber(
      {required BuildContext buildContext,
      required String title,
      required String subTitle,
      VoidCallback? onCloseClick,
      bool? isCloseButtonVisible = false,
      required VoidCallback onVerify}) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
            image: AppAsset.document_success,
            title: title,
            subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: subTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: Constants.kSize14,
                      color: context.getColor(AppColor.primary_black))),
            ),
            primaryButtonTitle: "Verify",
            isCloseButtonVisible: isCloseButtonVisible ?? false,
            onCloseButtonClick: () {
              Navigator.pop(context);
              onCloseClick?.call();
            },
            onPrimaryButtonClick: () {
              Navigator.pop(context);
              onVerify.call();
            });
      },
      barrierDismissible: false,
    );
  }

  static void showPopupForOTPScreen({
    required BuildContext buildContext,
    required String title,
    required String subTitle,
    required bool isDismissBackScreen,
    Function? onClickOk,
    VoidCallback? onCloseClick,
    bool? isCloseButtonVisible = false,
  }) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
            image: AppAsset.document_warning,
            title: title,
            isCloseButtonVisible: isCloseButtonVisible ?? false,
            onCloseButtonClick: () {
              Navigator.pop(context);
              onCloseClick?.call();
            },
            subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: subTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: Constants.kSize14,
                      color: context.getColor(AppColor.primary_black))),
            ),
            primaryButtonTitle:
                context.dispositionAndDepositionLocalization.okText,
            onPrimaryButtonClick: () {
              Navigator.pop(context);
              if (isDismissBackScreen) {
                onClickOk?.call();
              }
            });
      },
      barrierDismissible: false,
    );
  }

  static void onBackButtonPopup(BuildContext buildContext) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
          key: ValueKey("k_DialogBoxWidget_OnBackPress"),
          title: context.dispositionAndDepositionLocalization.alertText,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
                text: context.dispositionAndDepositionLocalization
                    .youHaveUnsavedInformationText,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_black))),
          ),
          primaryButtonTitle: getTranslated(context, "ok_text"),
          onPrimaryButtonClick: () {
            Navigator.of(context).pop();
            collectionGlobalNavigatorKey.currentState?.pop();
          },
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.of(context).pop();
          },
        );
      },
      barrierDismissible: false,
    );
  }

  static void showPopupForNoValidNumber(
      BuildContext buildContext, String title, String subTitle) {
    showDialog(
      context: buildContext,
      builder: (BuildContext context) {
        return CustomDialogBoxWidget(
            image: AppAsset.document_success,
            title: title,
            subTitle: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                  text: subTitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: Constants.kSize14,
                      color: context.getColor(AppColor.primary_black))),
            ),
            primaryButtonTitle:
                context.dispositionAndDepositionLocalization.okText,
            onPrimaryButtonClick: () {
              Navigator.pop(context);
            });
      },
      barrierDismissible: false,
    );
  }

  static void showDialogForWithoutOtpValidation({
    required BuildContext context,
    required AppAsset image,
    required String primaryButtonTitle,
    required String title,
    required String subTitle,
    Function? onClickOk,
    VoidCallback? onCloseClick,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return CustomDialogBoxWidget(
          isCloseButtonVisible: true,
          onCloseButtonClick: () {
            Navigator.pop(context);
            onCloseClick?.call();
          },
          primaryButtonTitle: primaryButtonTitle,
          onPrimaryButtonClick: () {
            Navigator.pop(context);
            // if (isDismissBackScreen) {
            onClickOk?.call();
            // }
          },
          image: image,
          title: title,
          subTitle: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              text: subTitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontSize: Constants.kSize14,
                    color: context.getColor(AppColor.primary_red),
                  ),
            ),
          ),
        );
      },
    );
  }
}
